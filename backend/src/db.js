const mysql = require('mysql2/promise');

const pool = mysql.createPool({
  host: process.env.MYSQL_HOST || 'db',
  port: Number(process.env.MYSQL_PORT || 3306),
  user: process.env.MYSQL_USER || 'root',
  password: process.env.MYSQL_PASSWORD || 'admin',
  database: process.env.MYSQL_DATABASE || 'farm_optimizer',
  waitForConnections: true,
  connectionLimit: 10,
  decimalNumbers: true
});

async function ensureDefaultBoosters() {
  const defaults = [
    ['Booster TP 400%', 1, 0, 0, 400],
    ['Booster Money 400%', 0, 1, 0, 400],
    ['Booster XP 400%', 0, 0, 1, 400]
  ];
  for (const [nome, afeta_tp, afeta_money, afeta_xp, percentual] of defaults) {
    await pool.query(
      `INSERT INTO boosters (nome, afeta_tp, afeta_money, afeta_xp, percentual, ativo)
       SELECT ?, ?, ?, ?, ?, 0
       WHERE NOT EXISTS (SELECT 1 FROM boosters WHERE nome=?)`,
      [nome, afeta_tp, afeta_money, afeta_xp, percentual, nome]
    );
  }
}

async function waitForDb() {
  let lastError;
  for (let i = 0; i < 30; i++) {
    try {
      await pool.query('SELECT 1');
      await ensureDefaultBoosters();
      console.log('[db] MySQL conectado.');
      return;
    } catch (err) {
      lastError = err;
      console.log(`[db] aguardando MySQL... ${i + 1}/30`);
      await new Promise(r => setTimeout(r, 2000));
    }
  }
  throw lastError || new Error('Não foi possível conectar ao MySQL.');
}

module.exports = { pool, waitForDb };
