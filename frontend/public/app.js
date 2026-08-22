const API = window.FARM_API_URL || '/api';
let token = localStorage.getItem('farm_token') || '';
let state = { config: null, boosters: [], sagas: [], calc: null, user: null };
const $ = id => document.getElementById(id);

function fmt(n) {
  n = Number(n) || 0;
  const a = Math.abs(n);
  if (a >= 1e12) return (n / 1e12).toFixed(2) + 'T';
  if (a >= 1e9) return (n / 1e9).toFixed(2) + 'B';
  if (a >= 1e6) return (n / 1e6).toFixed(2) + 'M';
  if (a >= 1e3) return (n / 1e3).toFixed(2) + 'K';
  return n.toFixed(2);
}

async function parseResponse(r) {
  const text = await r.text();
  let data = null;
  try { data = text ? JSON.parse(text) : null; } catch (_) {}
  if (!r.ok) {
    if (data?.error) throw new Error(data.error);
    if (text.trim().startsWith('<')) {
      throw new Error(`A API não respondeu. Verifique se o backend está ativo e se FARM_API_URL está correto. (${r.status})`);
    }
    throw new Error(text || `Erro HTTP ${r.status}`);
  }
  return data;
}

async function api(path, opt = {}) {
  const headers = { 'Content-Type': 'application/json', ...(opt.headers || {}) };
  if (token) headers.Authorization = `Bearer ${token}`;
  const r = await fetch(API + path, { ...opt, headers });
  if (r.status === 401) {
    token = '';
    localStorage.removeItem('farm_token');
    showLogin();
    throw new Error('Não autenticado.');
  }
  return parseResponse(r);
}

function showLogin() { $('login-screen').classList.remove('hidden'); }
function hideLogin() { $('login-screen').classList.add('hidden'); }
function applyRoleUI() {
  const isAdmin = state.user?.role === 'admin';
  const dataTab = document.querySelector('.tab[data-tab="dados"]');
  if (dataTab) dataTab.style.display = isAdmin ? '' : 'none';
  if (!isAdmin && $('dados').classList.contains('active')) {
    document.querySelectorAll('.tab').forEach(x => x.classList.remove('active'));
    document.querySelectorAll('.page').forEach(x => x.classList.remove('active'));
    document.querySelector('.tab[data-tab="painel"]').classList.add('active');
    $('painel').classList.add('active');
  }
}

async function doLogin() {
  const nick = $('login-nick').value.trim();
  const senha = $('login-password').value.trim();
  $('login-error').textContent = '';
  if (!nick || !senha) {
    $('login-error').textContent = 'Informe o nick e a senha.';
    return;
  }
  try {
    const data = await api('/auth/login', {
      method: 'POST',
      body: JSON.stringify({ nick, senha })
    });
    token = data.token;
    localStorage.setItem('farm_token', token);
    state.user = data.user;
    $('current-user').textContent = data.user.nick;
    applyRoleUI();
    hideLogin();
    if (data.user.role === 'admin') {
      document.querySelectorAll('.tab').forEach(x => x.classList.remove('active'));
      document.querySelectorAll('.page').forEach(x => x.classList.remove('active'));
      document.querySelector('.tab[data-tab="dados"]').classList.add('active');
      $('dados').classList.add('active');
    }
    await load();
  } catch (e) {
    console.error(e);
    $('login-error').textContent = e.message;
  }
}

$('login-button').onclick = doLogin;
['login-nick', 'login-password'].forEach(id => {
  $(id).addEventListener('keydown', e => { if (e.key === 'Enter') doLogin(); });
});
$('logout').onclick = () => {
  token = '';
  localStorage.removeItem('farm_token');
  location.reload();
};

document.querySelectorAll('.tab').forEach(button => {
  button.onclick = () => {
    document.querySelectorAll('.tab').forEach(x => x.classList.remove('active'));
    document.querySelectorAll('.page').forEach(x => x.classList.remove('active'));
    button.classList.add('active');
    $(button.dataset.tab).classList.add('active');
  };
});

['rank', 'vip', 'clan', 'prestigio', 'horas', 'bardock'].forEach(id => $(id).addEventListener('input', preview));
function preview() {
  const d = 100 + (+$('rank').value || 0) + (+$('vip').value || 0) + (+$('clan').value || 0);
  const p = (+$('prestigio').value || 0) + 1;
  $('factor').textContent = `Drop do personagem: ${d.toFixed(1)}% • Prestígio: x${p} • Fórmula base: ${((d / 100) * p).toFixed(2)}x antes dos boosters`;
}

$('save-config').onclick = async () => {
  try {
    state.config = await api('/config', {
      method: 'PUT',
      body: JSON.stringify({
        rank_percent: +$('rank').value || 0,
        vip_percent: +$('vip').value || 0,
        clan_percent: +$('clan').value || 0,
        prestigio: +$('prestigio').value || 0,
        horas_farm_dia: +$('horas').value || 0,
        bardock_execucoes_dia: +$('bardock').value || 0
      })
    });
    await load();
  } catch (e) { showError(e); }
};

async function load() {
  const me = await api('/auth/me');
  state.user = me;
  $('current-user').textContent = me.nick;
  applyRoleUI();
  if (state.user?.role === 'admin') {
    state.config = null;
    [state.boosters, state.sagas] = await Promise.all([api('/boosters'), api('/sagas')]);
    state.calc = null;
    renderAdminBoosters();
    renderDataSagas();
    return;
  }

  [state.config, state.boosters, state.sagas, state.calc] = await Promise.all([
    api('/config'), api('/boosters'), api('/sagas'), api('/calculate')
  ]);
  fillConfig();
  renderBoosters();
  renderDaily();
  renderSagas();
  $('booster-admin').innerHTML = '';
  $('data-sagas').innerHTML = '';
}

function fillConfig() {
  ['rank', 'vip', 'clan', 'prestigio'].forEach((x, i) => $(x).value = [
    state.config.rank_percent, state.config.vip_percent, state.config.clan_percent, state.config.prestigio
  ][i]);
  $('horas').value = state.config.horas_farm_dia;
  $('bardock').value = state.config.bardock_execucoes_dia;
  preview();
}

function renderBoosters() {
  const resources = [
    { key: 'tp', label: 'TP', cls: 'tp', field: 'afeta_tp' },
    { key: 'money', label: 'Money', cls: 'money', field: 'afeta_money' },
    { key: 'xp', label: 'XP', cls: 'xp', field: 'afeta_xp' }
  ];

  $('boosters').innerHTML = resources.map(r => {
    const options = [200, 300, 400].map(percent => {
      const booster = state.boosters.find(b =>
        Number(b[r.field]) === 1 && Number(b.percentual) === percent
      );
      const active = booster && Number(booster.ativo) === 1;
      return `<button class="booster-option ${active ? 'selected' : ''}"
        data-id="${booster ? booster.id : ''}"
        ${booster ? '' : 'disabled'}>${percent}%</button>`;
    }).join('');

    return `<div class="booster-card">
      <div class="booster-card-head">
        <div><b>Booster ${r.label}</b><div class="tags"><span class="tag ${r.cls}">${r.label.toUpperCase()}</span><span class="tag">Escolha 1</span></div></div>
      </div>
      <div class="booster-options">${options}</div>
    </div>`;
  }).join('');

  document.querySelectorAll('.booster-option:not([disabled])').forEach(x => x.onclick = async () => {
    try {
      await api(`/boosters/${x.dataset.id}/toggle`, {
        method: 'PATCH',
        body: JSON.stringify({ ativo: !x.classList.contains('selected') })
      });
      await load();
    } catch (e) { showError(e); }
  });
}

function renderDaily() {
  const t = state.calc.totais_por_dia;
  $('daily-total').innerHTML = `
    <div class="stat"><div class="value">${fmt(t.tp)}</div><div class="label">TP máximo / dia</div></div>
    <div class="stat"><div class="value">${fmt(t.money)}</div><div class="label">Money máximo / dia</div></div>
    <div class="stat"><div class="value">${fmt(t.xp)}</div><div class="label">XP máximo / dia</div></div>`;
}

function renderSagas() {
  $('sagas').innerHTML = state.calc.sagas.map(s => `
    <div class="saga ${s.selecionada ? 'selected' : ''}">
      <div class="saga-head"><div><h3>${s.nome}</h3>
        <span class="pill">${s.categoria === 'standard' ? `${s.cooldown_minutos} min` : s.categoria === 'bardock' ? '8h' : '24h'}</span>
        <span class="pill">${s.execucoes_dia}x/dia</span>
      </div><label class="check"><input class="saga-toggle" data-id="${s.saga_id}" type="checkbox" ${s.selecionada ? 'checked' : ''}> Farmar</label></div>
      <div class="resources">
        <div class="resource"><b>TP</b><span>${fmt(s.por_dia.tp)}</span><small>${fmt(s.por_execucao.tp)} / execução</small></div>
        <div class="resource"><b>Money</b><span>${fmt(s.por_dia.money)}</span><small>${fmt(s.por_execucao.money)} / execução</small></div>
        <div class="resource"><b>XP</b><span>${fmt(s.por_dia.xp)}</span><small>${fmt(s.por_execucao.xp)} / execução</small></div>
      </div>
    </div>`).join('');
  document.querySelectorAll('.saga-toggle').forEach(x => x.onchange = async () => {
    try { await api(`/sagas/${x.dataset.id}/toggle`, { method: 'PATCH', body: JSON.stringify({ selecionada: x.checked }) }); await load(); }
    catch (e) { showError(e); }
  });
}

$('select-all-sagas').onclick = async () => {
  try { await api('/sagas/select-all', { method: 'PATCH', body: JSON.stringify({ selecionada: true }) }); await load(); }
  catch (e) { showError(e); }
};
$('clear-all-sagas').onclick = async () => {
  try { await api('/sagas/select-all', { method: 'PATCH', body: JSON.stringify({ selecionada: false }) }); await load(); }
  catch (e) { showError(e); }
};

$('add-saga').onclick = async () => {
  try {
    const nome = $('new-name').value.trim();
    if (!nome) return alert('Informe o nome.');
    await api('/sagas', { method: 'POST', body: JSON.stringify({ nome, cooldown_minutos: +$('new-cooldown').value || 30, categoria: $('new-category').value }) });
    $('new-name').value = '';
    await load();
  } catch (e) { showError(e); }
};

function renderAdminBoosters() {
  $('booster-admin').innerHTML = state.boosters.map(b => `
    <div class="admin-booster"><b>${b.nome}</b> — ${b.percentual}% — ${[b.afeta_tp ? 'TP' : '', b.afeta_money ? 'Money' : '', b.afeta_xp ? 'XP' : ''].filter(Boolean).join(', ')}
      <div class="admin-actions"><button class="danger del-booster" data-id="${b.id}">Excluir</button></div>
    </div>`).join('') || '<span class="muted">Nenhum booster.</span>';
  document.querySelectorAll('.del-booster').forEach(x => x.onclick = async () => {
    if (!confirm('Excluir este booster?')) return;
    try { await api(`/boosters/${x.dataset.id}`, { method: 'DELETE' }); await load(); } catch (e) { showError(e); }
  });
}

function renderDataSagas() {
  $('data-sagas').innerHTML = state.sagas.map(s => `
    <div class="admin-saga" data-saga="${s.id}">
      <div class="title-row">
        <div><b>${s.nome}</b> <span class="pill">${s.categoria} • ${s.cooldown_minutos} min</span> ${Number(s.ativo) ? '<span class="pill">Ativa</span>' : '<span class="pill">Inativa</span>'}</div>
        <div class="admin-actions">
          <button class="secondary edit-saga" data-id="${s.id}">Editar saga</button>
          <button class="danger del-saga" data-id="${s.id}">Excluir saga</button>
        </div>
      </div>
      <div class="saga-edit-form" id="saga-edit-${s.id}" hidden>
        <div class="inline-form">
          <input class="s-name" value="${escapeHtml(s.nome)}" placeholder="Nome da saga">
          <input class="s-cooldown" type="number" min="1" value="${s.cooldown_minutos}" placeholder="Cooldown em minutos">
          <select class="s-category">
            <option value="standard" ${s.categoria === 'standard' ? 'selected' : ''}>Normal</option>
            <option value="daily" ${s.categoria === 'daily' ? 'selected' : ''}>Diária (24h)</option>
            <option value="bardock" ${s.categoria === 'bardock' ? 'selected' : ''}>Bardock (8h)</option>
          </select>
          <label class="check"><input class="s-active" type="checkbox" ${Number(s.ativo) ? 'checked' : ''}> Ativa</label>
          <button class="primary save-saga" data-id="${s.id}">Salvar saga</button>
        </div>
      </div>
      <table class="npc-table"><thead><tr><th>NPC</th><th>TP M</th><th>Money K</th><th>XP K</th><th>Ordem</th><th></th></tr></thead><tbody>
      ${s.npcs.map(n => `<tr data-npc="${n.id}"><td><input class="n-name" value="${escapeHtml(n.nome)}"></td><td><input class="n-tp" type="number" step="0.001" value="${n.tp_milhoes}"></td><td><input class="n-money" type="number" step="0.001" value="${n.money_mil}"></td><td><input class="n-xp" type="number" step="0.001" value="${n.xp_mil}"></td><td><input class="n-order" type="number" step="1" value="${n.ordem}"></td><td><div class="admin-actions"><button class="secondary save-npc">Salvar</button><button class="danger del-npc">Excluir</button></div></td></tr>`).join('')}
      </tbody></table>
      <div class="admin-actions"><button class="secondary add-npc" data-id="${s.id}">+ NPC</button></div>
    </div>`).join('');

  document.querySelectorAll('.edit-saga').forEach(x => x.onclick = () => {
    const form = $(`saga-edit-${x.dataset.id}`);
    form.hidden = !form.hidden;
  });

  document.querySelectorAll('.save-saga').forEach(x => x.onclick = async () => {
    try {
      const card = x.closest('.admin-saga');
      await api(`/sagas/${x.dataset.id}`, {
        method: 'PUT',
        body: JSON.stringify({
          nome: card.querySelector('.s-name').value,
          cooldown_minutos: +card.querySelector('.s-cooldown').value || 0,
          categoria: card.querySelector('.s-category').value,
          ativo: card.querySelector('.s-active').checked
        })
      });
      await load();
    } catch (e) { showError(e); }
  });

  document.querySelectorAll('.del-saga').forEach(x => x.onclick = async () => {
    if (!confirm('Excluir a saga e todos os NPCs dela? Esta ação não pode ser desfeita.')) return;
    try { await api(`/sagas/${x.dataset.id}`, { method: 'DELETE' }); await load(); } catch (e) { showError(e); }
  });

  document.querySelectorAll('.add-npc').forEach(x => x.onclick = async () => {
    try { await api(`/sagas/${x.dataset.id}/npcs`, { method: 'POST', body: JSON.stringify({ nome: 'Novo NPC' }) }); await load(); }
    catch (e) { showError(e); }
  });

  document.querySelectorAll('.save-npc').forEach(x => x.onclick = async () => {
    try {
      const r = x.closest('tr');
      await api(`/npcs/${r.dataset.npc}`, { method: 'PUT', body: JSON.stringify({
        nome: r.querySelector('.n-name').value,
        tp_milhoes: +r.querySelector('.n-tp').value || 0,
        money_mil: +r.querySelector('.n-money').value || 0,
        xp_mil: +r.querySelector('.n-xp').value || 0,
        ordem: +r.querySelector('.n-order').value || 0
      }) });
      await load();
    } catch (e) { showError(e); }
  });

  document.querySelectorAll('.del-npc').forEach(x => x.onclick = async () => {
    if (!confirm('Excluir este NPC?')) return;
    try { await api(`/npcs/${x.closest('tr').dataset.npc}`, { method: 'DELETE' }); await load(); }
    catch (e) { showError(e); }
  });
}

function escapeHtml(value) {
  return String(value ?? '').replace(/[&<>'"]/g, char => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', "'": '&#39;', '"': '&quot;'
  }[char]));
}

function showError(e) {
  console.error(e);
  alert(e.message || 'Não foi possível atualizar os dados.');
}

if (token) load().catch(e => { console.error(e); showLogin(); });
else showLogin();
