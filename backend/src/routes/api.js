const express = require('express');
const crypto = require('crypto');
const { pool } = require('../db');
const { calcularTudo } = require('../calc');
const router = express.Router();

const tokenSecret = process.env.ADMIN_TOKEN_SECRET || 'farm-optimizer-simple-secret';
function signToken(payload) {
  const body = Buffer.from(JSON.stringify(payload), 'utf8').toString('base64url');
  const sig = crypto.createHmac('sha256', tokenSecret).update(body).digest('base64url');
  return `${body}.${sig}`;
}
function getUser(req) {
  const header = req.headers.authorization || '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  if (!token || !token.includes('.')) return null;
  const parts = token.split('.');
  if (parts.length != 2) return null;
  const [body, sig] = parts;
  const expected = crypto.createHmac('sha256', tokenSecret).update(body).digest('base64url');
  if (sig.length !== expected.length || !crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected))) return null;
  try {
    const payload = JSON.parse(Buffer.from(body, 'base64url').toString('utf8'));
    return payload?.nick ? payload : null;
  } catch { return null; }
}

router.post('/auth/login', async (req, res) => {
  const nick = String(req.body.nick || '').trim();
  const senha = String(req.body.senha || '').trim();
  const adminNick = String(process.env.ADMIN_NICK || 'admin').trim();
  const adminPassword = String(process.env.ADMIN_PASSWORD || 'admin123456segurodemais');

  if (nick === adminNick) {
    if (senha !== adminPassword) return res.status(401).json({ error: 'Nick ou senha inválidos.' });
    const user = { id: null, nick: adminNick, role: 'admin' };
    return res.json({ token: signToken(user), user });
  }

  if (!nick || senha !== nick) return res.status(401).json({ error: 'Nick ou senha inválidos.' });
  const [rows] = await pool.query('SELECT id, nick FROM users WHERE nick=? AND ativo=1', [nick]);
  if (!rows.length) return res.status(401).json({ error: 'Nick não autorizado.' });
  const user = { ...rows[0], role: 'player' };
  res.json({ token: signToken(user), user });
});

router.use(async (req, res, next) => {
  const user = getUser(req);
  if (!user) return res.status(401).json({ error: 'Não autenticado.' });
  if (user.role === 'admin' && user.nick === String(process.env.ADMIN_NICK || 'admin')) {
    req.user = { id: null, nick: user.nick, role: 'admin' };
    return next();
  }
  const [rows] = await pool.query('SELECT id, nick FROM users WHERE nick=? AND ativo=1', [user.nick]);
  if (!rows.length) return res.status(401).json({ error: 'Usuário inválido.' });
  req.user = { ...rows[0], role: 'player' };
  next();
});

const requireAdmin = (req, res, next) => {
  if (req.user?.role !== 'admin') return res.status(403).json({ error: 'Acesso restrito ao administrador.' });
  next();
};

router.get('/auth/me', (req,res) => res.json(req.user));
router.post('/auth/logout', (req,res) => res.json({ ok:true }));

router.get('/config', async (req,res) => {
  if (req.user.role === 'admin') return res.json(null);
  const [rows] = await pool.query('SELECT * FROM player_config WHERE user_id=?', [req.user.id]);
  res.json(rows[0] || null);
});
router.put('/config', async (req,res) => {
  if (req.user.role === 'admin') return res.status(403).json({ error: 'A conta admin não possui configuração de farm.' });
  const {rank_percent=0,vip_percent=0,clan_percent=0,prestigio=0,horas_farm_dia=8,bardock_execucoes_dia=3}=req.body;
  const bardock = Math.max(0, Math.min(3, Math.floor(Number(bardock_execucoes_dia) || 0)));
  const horas = Math.max(0, Math.min(24, Number(horas_farm_dia) || 0));
  await pool.query(`UPDATE player_config SET rank_percent=?,vip_percent=?,clan_percent=?,prestigio=?,horas_farm_dia=?,bardock_execucoes_dia=? WHERE user_id=?`,
    [rank_percent,vip_percent,clan_percent,prestigio,horas,bardock,req.user.id]);
  const [rows]=await pool.query('SELECT * FROM player_config WHERE user_id=?',[req.user.id]); res.json(rows[0]);
});

router.get('/boosters', async (req,res)=>{
  const [rows]=await pool.query(`SELECT b.*, COALESCE(pb.ativo,0) AS ativo
    FROM boosters b LEFT JOIN player_boosters pb ON pb.booster_id=b.id AND pb.user_id=? ORDER BY b.id`,[req.user.id]);
  res.json(rows);
});
router.patch('/boosters/:id/toggle', async (req,res)=>{
  const ativo = !!req.body.ativo;
  const [selectedRows] = await pool.query('SELECT * FROM boosters WHERE id=?',[req.params.id]);
  if (!selectedRows.length) return res.status(404).json({error:'Booster não encontrado.'});
  const selected = selectedRows[0];

  // Cada recurso tem apenas UM booster ativo por jogador.
  if (ativo) {
    const fields = [];
    if (Number(selected.afeta_tp) === 1) fields.push('afeta_tp=1');
    if (Number(selected.afeta_money) === 1) fields.push('afeta_money=1');
    if (Number(selected.afeta_xp) === 1) fields.push('afeta_xp=1');
    if (fields.length) {
      await pool.query(`UPDATE player_boosters pb JOIN boosters b ON b.id=pb.booster_id
        SET pb.ativo=0 WHERE pb.user_id=? AND pb.ativo=1 AND pb.booster_id<>?
        AND (${fields.join(' OR ')})`, [req.user.id, req.params.id]);
    }
  }

  await pool.query(`INSERT INTO player_boosters (user_id,booster_id,ativo) VALUES (?,?,?)
    ON DUPLICATE KEY UPDATE ativo=VALUES(ativo)`,[req.user.id,req.params.id,ativo]);
  const [rows]=await pool.query(`SELECT b.*, COALESCE(pb.ativo,0) AS ativo FROM boosters b LEFT JOIN player_boosters pb ON pb.booster_id=b.id AND pb.user_id=? WHERE b.id=?`,[req.user.id,req.params.id]);
  res.json(rows[0]);
});
router.post('/boosters', requireAdmin, async (req,res)=>{
  const {nome,afeta_tp,afeta_money,afeta_xp,percentual}=req.body;
  const [r]=await pool.query('INSERT INTO boosters (nome,afeta_tp,afeta_money,afeta_xp,percentual) VALUES (?,?,?,?,?)',[nome,!!afeta_tp,!!afeta_money,!!afeta_xp,percentual]);
  const [rows]=await pool.query('SELECT * FROM boosters WHERE id=?',[r.insertId]); res.status(201).json(rows[0]);
});
router.put('/boosters/:id', requireAdmin, async (req,res)=>{
  const {nome,afeta_tp,afeta_money,afeta_xp,percentual}=req.body;
  await pool.query('UPDATE boosters SET nome=?,afeta_tp=?,afeta_money=?,afeta_xp=?,percentual=? WHERE id=?',[nome,!!afeta_tp,!!afeta_money,!!afeta_xp,percentual,req.params.id]);
  const [rows]=await pool.query('SELECT * FROM boosters WHERE id=?',[req.params.id]); res.json(rows[0]);
});
router.delete('/boosters/:id', requireAdmin, async (req,res)=>{await pool.query('DELETE FROM boosters WHERE id=?',[req.params.id]);res.status(204).send();});

router.get('/sagas', async (req,res)=>{
  const [sagas]=await pool.query(`SELECT s.*, COALESCE(ps.selecionada,0) AS selecionada FROM sagas s LEFT JOIN player_saga_selection ps ON ps.saga_id=s.id AND ps.user_id=? ORDER BY s.id`,[req.user.id]);
  const [npcs]=await pool.query('SELECT * FROM saga_npcs ORDER BY saga_id,ordem,id');
  res.json(sagas.map(s=>({...s,npcs:npcs.filter(n=>n.saga_id===s.id)})));
});
router.post('/sagas', requireAdmin, async (req,res)=>{
  const {nome,cooldown_minutos=30,categoria='standard'}=req.body;
  const [r]=await pool.query('INSERT INTO sagas (nome,cooldown_minutos,categoria) VALUES (?,?,?)',[nome,cooldown_minutos,categoria]);
  res.status(201).json({id:r.insertId,nome,cooldown_minutos,categoria});
});
router.put('/sagas/:id', requireAdmin, async (req,res)=>{
  const {nome,cooldown_minutos,categoria,ativo=true}=req.body;
  const cleanName = String(nome || '').trim();
  const cooldown = Number(cooldown_minutos);
  const allowedCategories = new Set(['standard','daily','bardock']);
  if (!cleanName) return res.status(400).json({error:'Informe o nome da saga.'});
  if (!Number.isInteger(cooldown) || cooldown < 1) return res.status(400).json({error:'Cooldown inválido.'});
  if (!allowedCategories.has(categoria)) return res.status(400).json({error:'Categoria inválida.'});
  await pool.query('UPDATE sagas SET nome=?,cooldown_minutos=?,categoria=?,ativo=? WHERE id=?',[cleanName,cooldown,categoria,!!ativo,req.params.id]);
  const [rows]=await pool.query('SELECT * FROM sagas WHERE id=?',[req.params.id]);
  if (!rows.length) return res.status(404).json({error:'Saga não encontrada.'});
  res.json(rows[0]);
});
router.patch('/sagas/:id/toggle', async (req,res)=>{
  await pool.query(`INSERT INTO player_saga_selection (user_id,saga_id,selecionada) VALUES (?,?,?) ON DUPLICATE KEY UPDATE selecionada=VALUES(selecionada)`,[req.user.id,req.params.id,!!req.body.selecionada]);
  const [rows]=await pool.query(`SELECT s.*, COALESCE(ps.selecionada,0) AS selecionada FROM sagas s LEFT JOIN player_saga_selection ps ON ps.saga_id=s.id AND ps.user_id=? WHERE s.id=?`,[req.user.id,req.params.id]);res.json(rows[0]);
});
router.patch('/sagas/select-all', async (req,res)=>{
  const selecionada = !!req.body.selecionada;
  await pool.query(`INSERT INTO player_saga_selection (user_id,saga_id,selecionada) SELECT ?,id,? FROM sagas ON DUPLICATE KEY UPDATE selecionada=VALUES(selecionada)`, [req.user.id, selecionada]);
  res.json({ok:true,selecionada});
});
router.delete('/sagas/:id', requireAdmin, async (req,res)=>{await pool.query('DELETE FROM sagas WHERE id=?',[req.params.id]);res.status(204).send();});

router.post('/sagas/:sagaId/npcs', requireAdmin, async (req,res)=>{
  const {nome,tp_milhoes=0,money_mil=0,xp_mil=0,ordem=0}=req.body;
  const [r]=await pool.query('INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (?,?,?,?,?,?)',[req.params.sagaId,nome,tp_milhoes,money_mil,xp_mil,ordem]);
  const [rows]=await pool.query('SELECT * FROM saga_npcs WHERE id=?',[r.insertId]);res.status(201).json(rows[0]);
});
router.put('/npcs/:id', requireAdmin, async (req,res)=>{
  const {nome,tp_milhoes=0,money_mil=0,xp_mil=0,ordem=0}=req.body;
  await pool.query('UPDATE saga_npcs SET nome=?,tp_milhoes=?,money_mil=?,xp_mil=?,ordem=? WHERE id=?',[nome,tp_milhoes,money_mil,xp_mil,ordem,req.params.id]);
  const [rows]=await pool.query('SELECT * FROM saga_npcs WHERE id=?',[req.params.id]);res.json(rows[0]);
});
router.delete('/npcs/:id', requireAdmin, async (req,res)=>{await pool.query('DELETE FROM saga_npcs WHERE id=?',[req.params.id]);res.status(204).send();});

router.get('/calculate', async (req,res)=>{
  if (req.user.role === 'admin') return res.status(403).json({ error: 'A conta admin não utiliza o cálculo de farm.' });
  const [[config]] = await pool.query('SELECT * FROM player_config WHERE user_id=?',[req.user.id]);
  if (!config) return res.status(404).json({ error: 'Configuração do jogador não encontrada.' });
  const [boosters] = await pool.query(`SELECT b.*, COALESCE(pb.ativo,0) AS ativo FROM boosters b LEFT JOIN player_boosters pb ON pb.booster_id=b.id AND pb.user_id=?`,[req.user.id]);
  const [sagas] = await pool.query(`SELECT s.*, COALESCE(ps.selecionada,0) AS selecionada FROM sagas s LEFT JOIN player_saga_selection ps ON ps.saga_id=s.id AND ps.user_id=? WHERE s.ativo=1 ORDER BY s.id`,[req.user.id]);
  const [npcs] = await pool.query('SELECT * FROM saga_npcs ORDER BY saga_id,ordem,id');
  res.json(calcularTudo(config,boosters,sagas.map(s=>({...s,npcs:npcs.filter(n=>n.saga_id===s.id)}))));
});
module.exports=router;
