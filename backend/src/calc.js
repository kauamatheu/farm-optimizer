function dropFactor(config) {
  const rank = Number(config.rank_percent) || 0;
  const vip = Number(config.vip_percent) || 0;
  const clan = Number(config.clan_percent) || 0;
  return (100 + rank + vip + clan) / 100;
}

function prestigeFactor(config) {
  return (Number(config.prestigio) || 0) + 1;
}

function boosterFactorFor(resource, boosters) {
  const field = `afeta_${resource}`;
  // Boosters do mesmo recurso NÃO são acumulativos: apenas um pode valer.
  const active = boosters.find(b => Number(b.ativo) === 1 && Number(b[field]) === 1);
  return active ? (Number(active.percentual) / 100) : 1;
}

function sumNpcValues(saga) {
  return saga.npcs.reduce((acc, npc) => {
    acc.tp += Number(npc.tp_milhoes) || 0;
    acc.money += Number(npc.money_mil) || 0;
    acc.xp += Number(npc.xp_mil) || 0;
    return acc;
  }, { tp: 0, money: 0, xp: 0 });
}

function calcularTudo(config, boosters, sagas) {
  const dFactor = dropFactor(config);
  const pFactor = prestigeFactor(config);
  const factors = {
    tp: dFactor * pFactor * boosterFactorFor('tp', boosters),
    money: dFactor * pFactor * boosterFactorFor('money', boosters),
    xp: dFactor * pFactor * boosterFactorFor('xp', boosters)
  };
  const horas = Math.max(0, Number(config.horas_farm_dia) || 0);
  const bardockExecucoes = Math.max(0, Math.min(3, Math.floor(Number(config.bardock_execucoes_dia) || 0)));

  const resultado = sagas.map(saga => {
    const base = sumNpcValues(saga);
    const porExecucao = {
      tp: base.tp * 1_000_000 * factors.tp,
      money: base.money * 1_000 * factors.money,
      xp: base.xp * 1_000 * factors.xp
    };
    const cooldown = Number(saga.cooldown_minutos) || 30;
    let execucoesDia = 0;
    if (Number(saga.selecionada) === 1) {
      if (saga.categoria === 'standard') execucoesDia = Math.floor((horas * 60) / cooldown);
      else if (saga.categoria === 'bardock') execucoesDia = bardockExecucoes;
      else if (saga.categoria === 'daily') execucoesDia = 1;
    }
    const execucoesHora = saga.categoria === 'standard' ? 60 / cooldown : 0;
    const porDia = {
      tp: porExecucao.tp * execucoesDia,
      money: porExecucao.money * execucoesDia,
      xp: porExecucao.xp * execucoesDia
    };
    return {
      saga_id: saga.id, nome: saga.nome, categoria: saga.categoria,
      cooldown_minutos: cooldown, qtd_npcs: saga.npcs.length,
      selecionada: Number(saga.selecionada) === 1,
      execucoes_por_hora: execucoesHora,
      execucoes_dia: execucoesDia,
      base,
      por_execucao: porExecucao,
      por_dia: porDia,
      por_hora: {
        tp: porExecucao.tp * execucoesHora,
        money: porExecucao.money * execucoesHora,
        xp: porExecucao.xp * execucoesHora
      }
    };
  });

  const totaisDia = resultado.filter(s => s.selecionada).reduce((acc, s) => {
    acc.tp += s.por_dia.tp; acc.money += s.por_dia.money; acc.xp += s.por_dia.xp; return acc;
  }, {tp:0,money:0,xp:0});
  const standardSelected = resultado.filter(s => s.selecionada && s.categoria === 'standard');
  const totaisHora = standardSelected.reduce((acc, s) => {
    acc.tp += s.por_hora.tp; acc.money += s.por_hora.money; acc.xp += s.por_hora.xp; return acc;
  }, {tp:0,money:0,xp:0});

  return {
    fatores: {
      drop_percent: 100 + Number(config.rank_percent) + Number(config.vip_percent) + Number(config.clan_percent),
      drop_factor: dFactor,
      prestigio: Number(config.prestigio) || 0,
      prestige_factor: pFactor,
      booster_factor_tp: boosterFactorFor('tp', boosters),
      booster_factor_money: boosterFactorFor('money', boosters),
      booster_factor_xp: boosterFactorFor('xp', boosters),
      total_factor_tp: factors.tp, total_factor_money: factors.money, total_factor_xp: factors.xp
    },
    planejamento: { horas_farm_dia: horas, bardock_execucoes_dia: bardockExecucoes },
    sagas: resultado,
    totais_por_hora: totaisHora,
    totais_por_dia: totaisDia
  };
}
module.exports = { calcularTudo, dropFactor, prestigeFactor, boosterFactorFor };
