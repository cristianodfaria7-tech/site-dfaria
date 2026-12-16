/* Formulário único de orçamento D'Faria (v4: links de WhatsApp abrem o WhatsApp direto) — janela (todos os botões) e página /orcamento.
   Regras: WhatsApp obrigatório (frente e PHP), e-mail opcional, cidade separada do local,
   faixa de investimento, nº do pedido (DF-AAMMDD-XXXX) e origem do anúncio (gclid/utm) no aviso interno.
   Depois de enviar: tela "Recebido" + botão do WhatsApp com os dados já escritos. */
(function () {
  'use strict';

  var WHATSAPP_NUMERO = '5515996834734';
  var STORAGE_KEY = 'dfaria_orcamento_rascunho_v1';
  var ENDPOINT = '/api/enviar-orcamento.php';

  var TIPOS_EVENTO = ['Casamento', 'Aniversário', 'Confraternização de empresa', 'Churrasco para empresa',
    'Coffee break', 'Formatura', 'Evento em condomínio', 'Outro'];

  /* Cidades com página no site (Regiões atendidas). */
  var CIDADES = ['Cesário Lange', 'Tatuí', 'Porangaba', 'Conchas', 'Cerquilho', 'Pereiras', 'Tietê'];

  /* PENDENTE (Cristiano validar): faixas pensadas a partir da tabela de preços do site
     (R$ 120 a R$ 195 por pessoa para 100 convidados, mínimo de 30 convidados, evento mínimo R$ 3.500). */
  var FAIXAS = ['Até R$ 5 mil', 'De R$ 5 mil a R$ 10 mil', 'De R$ 10 mil a R$ 20 mil', 'Acima de R$ 20 mil', 'Ainda não sei'];

  var CARDAPIOS_INTERESSE = ['Churrasco', 'Ilhas de frios', 'Finger foods', 'Jantar', 'Almoço', 'Coffee break', 'Ainda não sei'];

  var modal = null;
  var quemAbriu = null;

  function cfg() { return window.DFARIA_CFG || {}; }
  function hojeISO() {
    var d = new Date();
    return d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
  }
  function dataBR(iso) {
    if (!/^\d{4}-\d{2}-\d{2}$/.test(iso || '')) return iso || '';
    var p = iso.split('-'); return p[2] + '/' + p[1] + '/' + p[0];
  }
  function formatarTelefone(v) {
    var n = String(v || '').replace(/\D/g, '').slice(0, 11);
    if (n.length <= 2) return n ? '(' + n : '';
    if (n.length <= 6) return '(' + n.slice(0, 2) + ') ' + n.slice(2);
    if (n.length <= 10) return '(' + n.slice(0, 2) + ') ' + n.slice(2, 6) + '-' + n.slice(6);
    return '(' + n.slice(0, 2) + ') ' + n.slice(2, 7) + '-' + n.slice(7);
  }
  function esc(s) { return String(s == null ? '' : s).replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;'); }
  function lerRascunho() { try { return JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}') || {}; } catch (e) { return {}; } }
  function salvarRascunho(d) { try { localStorage.setItem(STORAGE_KEY, JSON.stringify(d)); } catch (e) {} }
  function limparRascunho() { try { localStorage.removeItem(STORAGE_KEY); } catch (e) {} }
  function novoPedidoId() {
    var d = new Date();
    var r = Math.random().toString(36).slice(2, 6).toUpperCase();
    while (r.length < 4) r += 'X';
    return 'DF-' + String(d.getFullYear()).slice(2) + String(d.getMonth() + 1).padStart(2, '0') + String(d.getDate()).padStart(2, '0') + '-' + r;
  }

  function inferirCardapioPorPagina() {
    var p = (location.pathname || '').toLowerCase();
    if (/churrasco|parrilla|costela/.test(p)) return 'Churrasco';
    if (/frios/.test(p)) return 'Ilhas de frios';
    if (/finger/.test(p)) return 'Finger foods';
    if (/jantar|massa/.test(p)) return 'Jantar';
    if (/almoco|feijoada/.test(p)) return 'Almoço';
    if (/coffee|cafe|brunch/.test(p)) return 'Coffee break';
    return '';
  }
  function inferirTipoPorPagina() {
    var p = decodeURIComponent(location.pathname || '').toLowerCase();
    if (/churrasco-para-empresas/.test(p)) return 'Churrasco para empresa';
    if (/corporativ/.test(p)) return 'Confraternização de empresa';
    if (/casamento/.test(p)) return 'Casamento';
    if (/formatura/.test(p)) return 'Formatura';
    if (/aniversario/.test(p)) return 'Aniversário';
    return '';
  }
  function inferirCidadePorPagina() {
    var p = decodeURIComponent(location.pathname || '').toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
    for (var i = 0; i < CIDADES.length; i++) {
      var slug = CIDADES[i].toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/\s+/g, '-');
      if (p.indexOf('buffet-em-' + slug) >= 0) return CIDADES[i];
    }
    if (/jataba|jatoba|manaca|haras/.test(p)) return 'Cesário Lange';
    return '';
  }
  function inferirOrigem(el) {
    if (el && el.getAttribute && el.getAttribute('data-orcamento')) return el.getAttribute('data-orcamento');
    var path = location.pathname || '/';
    try { path = decodeURIComponent(path); } catch (e) {}
    var txt = (el && (el.textContent || (el.getAttribute && el.getAttribute('aria-label')) || '') || '').trim().slice(0, 40);
    return path + (txt ? ' — ' + txt : '');
  }

  function validarCampo(nome, valor, dados) {
    var v = String(valor || '').trim();
    if (nome === 'nome') { if (v.length < 2) return 'Informe seu nome.'; }
    else if (nome === 'whatsapp') { var dig = v.replace(/\D/g, ''); if (dig.length < 10 || dig.length > 11) return 'Informe seu WhatsApp com DDD (obrigatório).'; }
    else if (nome === 'email') { if (v && !/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v)) return 'E-mail inválido (ou deixe em branco).'; }
    else if (nome === 'tipo_evento') { if (!v) return 'Escolha o tipo de evento.'; }
    else if (nome === 'data_evento') {
      if (!/^\d{4}-\d{2}-\d{2}$/.test(v)) return 'Informe a data prevista do evento.';
      if (v < hojeISO()) return 'A data do evento não pode estar no passado.';
    }
    else if (nome === 'cidade') { if (!v) return 'Escolha a cidade do evento.'; }
    else if (nome === 'cidade_outra') { if (dados && dados.cidade === 'Outra cidade' && v.length < 2) return 'Escreva o nome da cidade.'; }
    else if (nome === 'convidados') { var n = Number(v); if (!Number.isInteger(n) || n < 1 || n > 100000) return 'Informe o número aproximado de convidados.'; }
    else if (nome === 'faixa_investimento') { if (!v) return 'Escolha uma faixa (pode ser "Ainda não sei").'; }
    return '';
  }
  var OBRIGATORIOS = ['nome', 'whatsapp', 'email', 'tipo_evento', 'data_evento', 'cidade', 'cidade_outra', 'convidados', 'faixa_investimento'];

  function opcoes(lista, atual, vazio) {
    return (vazio ? '<option value="">' + vazio + '</option>' : '') + lista.map(function (t) {
      return '<option value="' + esc(t) + '"' + (atual === t ? ' selected' : '') + '>' + esc(t) + '</option>';
    }).join('');
  }

  function htmlFormulario(rasc, prefixo) {
    var id = function (x) { return prefixo + x; };
    var cidadeAtual = rasc.cidade || inferirCidadePorPagina();
    return '<form class="df-orc-form" novalidate>' +
      '<input type="text" name="website" tabindex="-1" autocomplete="off" aria-hidden="true" class="df-orc-hp">' +
      '<div class="df-orc-grid">' +
        campo('nome', 'Nome *', '<input id="' + id('nome') + '" name="nome" type="text" required autocomplete="name" placeholder="Seu nome" value="' + esc(rasc.nome) + '">', true, id) +
        campo('whatsapp', 'WhatsApp com DDD *', '<input id="' + id('whatsapp') + '" name="whatsapp" type="tel" inputmode="tel" required autocomplete="tel" placeholder="(15) 99999-9999" maxlength="15" value="' + esc(rasc.whatsapp) + '">', false, id) +
        campo('email', 'E-mail (opcional)', '<input id="' + id('email') + '" name="email" type="email" autocomplete="email" placeholder="voce@email.com" maxlength="255" value="' + esc(rasc.email) + '">', false, id) +
        campo('tipo_evento', 'Tipo de evento *', '<select id="' + id('tipo_evento') + '" name="tipo_evento" required>' + opcoes(TIPOS_EVENTO, rasc.tipo_evento || inferirTipoPorPagina(), 'Selecione...') + '</select>', false, id) +
        campo('data_evento', 'Data do evento *', '<input id="' + id('data_evento') + '" name="data_evento" type="date" required min="' + hojeISO() + '" value="' + esc(rasc.data_evento) + '">', false, id) +
        campo('convidados', 'Número de convidados *', '<input id="' + id('convidados') + '" name="convidados" type="number" inputmode="numeric" min="1" max="100000" step="1" required placeholder="Ex.: 80" value="' + esc(rasc.convidados) + '">', false, id) +
        campo('cidade', 'Cidade do evento *', '<select id="' + id('cidade') + '" name="cidade" required>' + opcoes(CIDADES.concat(['Outra cidade']), cidadeAtual, 'Selecione...') + '</select>', false, id) +
        campo('cidade_outra', 'Qual cidade? *', '<input id="' + id('cidade_outra') + '" name="cidade_outra" type="text" maxlength="100" placeholder="Nome da cidade" value="' + esc(rasc.cidade_outra) + '">', false, id, cidadeAtual !== 'Outra cidade') +
        campo('local', 'Local (opcional)', '<input id="' + id('local') + '" name="local" type="text" maxlength="200" placeholder="Salão, chácara, empresa, condomínio..." value="' + esc(rasc.local) + '">', false, id) +
        campo('faixa_investimento', 'Quanto pretende investir? *', '<select id="' + id('faixa_investimento') + '" name="faixa_investimento" required>' + opcoes(FAIXAS, rasc.faixa_investimento, 'Selecione...') + '</select>', false, id) +
        campo('cardapio', 'Cardápio de interesse', '<select id="' + id('cardapio') + '" name="cardapio">' + opcoes(CARDAPIOS_INTERESSE, rasc.cardapio || inferirCardapioPorPagina() || 'Ainda não sei') + '</select>', false, id) +
        campo('mensagem', 'Mensagem (opcional)', '<textarea id="' + id('mensagem') + '" name="mensagem" rows="2" maxlength="2000" placeholder="Horário, restrições alimentares, estrutura do local...">' + esc(rasc.mensagem) + '</textarea>', true, id) +
      '</div>' +
      '<div class="df-orc-actions">' +
        '<button type="submit" class="btn-dfaria-primario df-orc-submit">Enviar pedido de orçamento</button>' +
        '<p class="df-orc-privacy">Sem compromisso. Seus dados são usados só para preparar o orçamento (<a href="/politica-de-privacidade" target="_blank" rel="noopener">privacidade</a>).</p>' +
      '</div>' +
    '</form>';
  }
  function campo(nome, rotulo, controle, largo, id, escondido) {
    return '<div class="df-orc-field' + (largo ? ' df-orc-field--wide' : '') + '" data-field="' + nome + '"' + (escondido ? ' hidden' : '') + '>' +
      '<label for="' + id(nome) + '">' + rotulo + '</label>' + controle + '<span class="df-orc-err" aria-live="polite"></span></div>';
  }

  function textoPrazo() {
    var h = Number(cfg().PRAZO_RESPOSTA_HORAS) || 0;
    if (h > 0) return 'Retornamos em até ' + h + ' hora' + (h > 1 ? 's' : '') + ' úteis.';
    return 'Retornamos o mais rápido possível, em horário comercial (' + (cfg().HORARIO || '09:00 às 17:00') + ').';
  }

  function montarMensagemZap(d) {
    var l = [
      'Olá! Quero um orçamento com a D’Faria.',
      '',
      '• Pedido: ' + d.pedido_id,
      '• Nome: ' + d.nome,
      '• Tipo de evento: ' + d.tipo_evento,
      '• Data: ' + dataBR(d.data_evento),
      '• Cidade: ' + d.cidade_final + (d.local ? ' — ' + d.local : ''),
      '• Convidados: ' + d.convidados,
      '• Investimento previsto: ' + d.faixa_investimento,
      '• Cardápio de interesse: ' + (d.cardapio || 'Ainda não sei')
    ];
    if (d.mensagem) l.push('• Observações: ' + d.mensagem);
    var cod = window.DFariaOrigem && window.DFariaOrigem.codigoCurto();
    if (cod) l.push('', '(' + cod + ')');
    return l.join('\n');
  }

  /* Liga um formulário (na janela ou na página). Retorna o elemento <form>. */
  function ligarFormulario(container, origem) {
    var form = container.querySelector('.df-orc-form');
    var tel = form.querySelector('[name="whatsapp"]');
    tel.addEventListener('input', function () { tel.value = formatarTelefone(tel.value); });

    function lerDados() {
      var fd = new FormData(form);
      var g = function (k) { return String(fd.get(k) || '').trim(); };
      var d = { nome: g('nome'), whatsapp: g('whatsapp'), email: g('email'), tipo_evento: g('tipo_evento'), data_evento: g('data_evento'),
        cidade: g('cidade'), cidade_outra: g('cidade_outra'), local: g('local'), convidados: g('convidados'),
        faixa_investimento: g('faixa_investimento'), cardapio: g('cardapio'), mensagem: g('mensagem'), website: g('website') };
      d.cidade_final = d.cidade === 'Outra cidade' ? d.cidade_outra : d.cidade;
      return d;
    }
    function erro(nome, msg) {
      var w = form.querySelector('[data-field="' + nome + '"]'); if (!w) return;
      w.classList.toggle('has-error', !!msg);
      var s = w.querySelector('.df-orc-err'); if (s) s.textContent = msg;
    }
    function aoMudar(ev) {
      var t = ev.target; if (!t || !t.name || t.name === 'website') return;
      var d = lerDados();
      if (t.name === 'cidade') {
        var w = form.querySelector('[data-field="cidade_outra"]');
        if (w) w.hidden = d.cidade !== 'Outra cidade';
      }
      var r = {}; for (var k in d) if (k !== 'website' && k !== 'cidade_final') r[k] = d[k];
      salvarRascunho(r);
      if (OBRIGATORIOS.indexOf(t.name) >= 0 && (ev.type === 'change' || form.querySelector('[data-field="' + t.name + '"].has-error'))) erro(t.name, validarCampo(t.name, t.value, d));
    }
    form.addEventListener('input', aoMudar);
    form.addEventListener('change', aoMudar);

    form.addEventListener('submit', function (ev) {
      ev.preventDefault();
      var d = lerDados();
      var primeiro = null;
      OBRIGATORIOS.forEach(function (c) {
        var e = validarCampo(c, d[c], d); erro(c, e);
        if (e && !primeiro) primeiro = form.querySelector('[name="' + c + '"]');
      });
      if (primeiro) { primeiro.focus(); return; }

      var botao = form.querySelector('.df-orc-submit');
      botao.disabled = true; botao.textContent = 'Enviando...';
      d.pedido_id = novoPedidoId();
      var origemTxt = window.DFariaOrigem ? window.DFariaOrigem.resumo() : '';
      var od = window.DFariaOrigem ? window.DFariaOrigem.dados() : {};
      var msgZap = montarMensagemZap(d);
      var urlApp = 'https://wa.me/' + WHATSAPP_NUMERO + '?text=' + encodeURIComponent(msgZap);
      var urlWeb = 'https://web.whatsapp.com/send?phone=' + WHATSAPP_NUMERO + '&text=' + encodeURIComponent(msgZap);

      /* conversão envio_orcamento: SÓ quando o servidor confirma o recebimento (ok). Nunca em erro de validação ou de envio.
         1 vez por pedido; o nº do pedido serve só para não contar duas vezes, não vai para o Google. */
      var tipoEnvio = container.classList.contains('df-orc-inline') ? 'orcamento_pagina' : 'orcamento_janela';
      function contarEnvio() {
        if (window.DFariaMedicao) window.DFariaMedicao.conversao('envio_orcamento', tipoEnvio, d.pedido_id);
      }

      /* aviso interno: o PHP manda e-mail na hora. O bloco "Dados internos" vai também dentro da mensagem
         para aparecer no e-mail mesmo com a versão antiga do PHP. */
      var interno = '\n\n--- Dados internos ---\nPedido: ' + d.pedido_id + '\nInvestimento previsto: ' + d.faixa_investimento +
        '\nBotão usado: ' + origem + '\n' + origemTxt;
      var corpo = {
        pedido_id: d.pedido_id, nome: d.nome, whatsapp: d.whatsapp, email: d.email,
        data_evento: d.data_evento, convidados: Number(d.convidados), tipo_evento: d.tipo_evento,
        cidade: d.cidade_final, local: d.local || '(não informado)', faixa_investimento: d.faixa_investimento,
        servicos: d.cardapio, mensagem: (d.mensagem || '') + interno, origem: origem,
        gclid: od.gclid || '', gbraid: od.gbraid || '', wbraid: od.wbraid || '',
        utm_source: od.utm_source || '', utm_medium: od.utm_medium || '', utm_campaign: od.utm_campaign || '',
        utm_term: od.utm_term || '', utm_content: od.utm_content || '', pagina_entrada: od.entrada || '',
        pagina_pedido: location.pathname, website: d.website
      };

      var terminou = false;
      function telaSucesso(okServidor) {
        if (terminou) return; terminou = true;
        limparRascunho();
        var sent = document.createElement('div');
        sent.className = 'df-orc-sent';
        sent.setAttribute('role', 'status');
        sent.innerHTML =
          '<p class="df-orc-ok-titulo">Recebido!</p>' +
          '<p class="df-orc-sub">Pedido nº <strong class="df-orc-pedido"></strong>. <span class="df-orc-prazo"></span></p>' +
          '<p class="df-orc-sub df-orc-aviso"></p>' +
          '<div class="df-orc-sent-btns">' +
            '<a class="btn-dfaria-primario df-orc-link-app" target="_blank" rel="noopener noreferrer">Enviar também pelo WhatsApp</a>' +
            '<a class="btn-dfaria-secundario df-orc-link-web df-orc-web-only" target="_blank" rel="noopener noreferrer">Usar WhatsApp Web</a>' +
          '</div>' +
          '<details class="df-orc-resumo"><summary>Ver a mensagem</summary><div class="df-orc-sent-box"></div></details>';
        sent.querySelector('.df-orc-pedido').textContent = d.pedido_id;
        sent.querySelector('.df-orc-prazo').textContent = textoPrazo();
        sent.querySelector('.df-orc-aviso').textContent = okServidor
          ? 'Para agilizar, envie também pelo WhatsApp: a mensagem já está pronta.'
          : 'Para garantir, toque no botão abaixo e envie pelo WhatsApp: a mensagem já está pronta.';
        sent.querySelector('.df-orc-sent-box').textContent = msgZap;
        sent.querySelector('.df-orc-link-app').href = urlApp;
        sent.querySelector('.df-orc-link-web').href = urlWeb;
        form.replaceWith(sent);
        sent.querySelector('.df-orc-link-app').focus();
      }
      var limite = setTimeout(function () { telaSucesso(false); }, 7000);
      try {
        fetch(ENDPOINT, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(corpo), keepalive: true })
          .then(function (r) { return r.json()['catch'](function () { return { ok: r.ok }; }); })
          .then(function (j) { clearTimeout(limite); var ok = !!(j && j.ok); if (ok) contarEnvio(); telaSucesso(ok); })
          ['catch'](function () { clearTimeout(limite); telaSucesso(false); });
      } catch (e) { clearTimeout(limite); telaSucesso(false); }
    });
    return form;
  }

  function focaveis(root) {
    return Array.prototype.filter.call(
      root.querySelectorAll('a[href], button:not([disabled]), input:not([type="hidden"]):not([disabled]):not(.df-orc-hp), select:not([disabled]), textarea:not([disabled]), summary'),
      function (el) { return el.offsetParent !== null; });
  }
  function fecharModal() {
    if (!modal) return;
    var overlay = modal.overlay;
    overlay.classList.remove('is-open');
    document.body.style.overflow = modal.prevOverflow;
    document.documentElement.classList.remove('df-orc-aberto');
    document.removeEventListener('keydown', onKeyDown, true);
    var destino = quemAbriu; modal = null;
    setTimeout(function () {
      if (overlay.parentNode) overlay.parentNode.removeChild(overlay);
      if (destino && destino.focus) destino.focus();
    }, 220);
  }
  function onKeyDown(ev) {
    if (!modal) return;
    if (ev.key === 'Escape') { ev.preventDefault(); fecharModal(); return; }
    if (ev.key !== 'Tab') return;
    var els = focaveis(modal.box); if (!els.length) return;
    var i = els.indexOf(document.activeElement);
    if (ev.shiftKey && i <= 0) { ev.preventDefault(); els[els.length - 1].focus(); }
    else if (!ev.shiftKey && (i === -1 || i === els.length - 1)) { ev.preventDefault(); els[0].focus(); }
  }

  function cabecalho(tituloId) {
    return '<p class="df-orc-eyebrow">D’Faria Gastronomia e Eventos</p>' +
      '<h2 id="' + tituloId + '" class="df-orc-title">Solicite seu orçamento</h2>' +
      '<p class="df-orc-sub">Leva 1 minuto. Sem compromisso.</p>';
  }

  function abrirModal(origemEl) {
    if (modal) return;
    /* na página /orcamento o formulário já está na tela: só leva até ele */
    var inline = document.querySelector('.df-orc-inline .df-orc-form');
    if (inline) { inline.scrollIntoView({ behavior: 'smooth', block: 'start' }); var p = inline.querySelector('input[name="nome"]'); if (p) setTimeout(function () { p.focus(); }, 400); return; }
    quemAbriu = origemEl || document.activeElement;
    var origem = inferirOrigem(origemEl);
    var overlay = document.createElement('div');
    overlay.className = 'df-orc-overlay';
    var box = document.createElement('div');
    box.className = 'df-orc-modal';
    box.setAttribute('role', 'dialog'); box.setAttribute('aria-modal', 'true'); box.setAttribute('aria-labelledby', 'df-orc-titulo');
    box.tabIndex = -1;
    box.innerHTML = '<div class="df-orc-header"><div>' + cabecalho('df-orc-titulo') + '</div>' +
      '<button type="button" class="df-orc-close" aria-label="Fechar janela de orçamento"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18"/><path d="m6 6 12 12"/></svg></button></div>' +
      htmlFormulario(lerRascunho(), 'df-orc-');
    overlay.appendChild(box);
    document.body.appendChild(overlay);
    modal = { overlay: overlay, box: box, prevOverflow: document.body.style.overflow };
    document.body.style.overflow = 'hidden';
    document.documentElement.classList.add('df-orc-aberto');
    requestAnimationFrame(function () { overlay.classList.add('is-open'); });
    overlay.addEventListener('click', function (ev) { if (ev.target === overlay) fecharModal(); });
    box.querySelector('.df-orc-close').addEventListener('click', fecharModal);
    document.addEventListener('keydown', onKeyDown, true);
    ligarFormulario(box, origem);
    var n = box.querySelector('input[name="nome"]'); if (n) n.focus();
  }

  /* Formulário fixo na página (/orcamento): <div class="df-orc-inline" data-orcamento-inline="orcamento:pagina"></div> */
  function montarInline() {
    document.querySelectorAll('[data-orcamento-inline]').forEach(function (c) {
      if (c.querySelector('.df-orc-form')) return;
      c.classList.add('df-orc-inline');
      c.innerHTML = htmlFormulario(lerRascunho(), 'df-orc-pg-');
      ligarFormulario(c, c.getAttribute('data-orcamento-inline') || 'orcamento:pagina');
    });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', montarInline); else montarInline();

  /* Botão de orçamento abre o formulário. Link de WhatsApp abre o WhatsApp direto (decisão de 16/12,
     substitui a de 30/11). Exceção: link de WhatsApp cujo texto é só "Solicite seu orçamento" (sem falar
     em WhatsApp) continua abrindo o formulário, porque é isso que o botão promete. */
  var RE_WA = /(?:wa\.me|api\.whatsapp\.com|web\.whatsapp\.com|whatsapp:\/\/)/i;
  function vaiParaFormulario(gatilho) {
    if (!gatilho || gatilho.closest('.df-orc-modal, .df-orc-inline')) return false;
    if (gatilho.classList.contains('site-menu-button') || gatilho.classList.contains('df-gal-filter-btn')) return false;
    var href = gatilho.getAttribute('href') || '';
    if (RE_WA.test(href)) {
      var rotulo = ((gatilho.textContent || '') + ' ' + (gatilho.getAttribute('aria-label') || '')).replace(/\s+/g, ' ');
      return /or[çc]amento/i.test(rotulo) && !/whats/i.test(rotulo);
    }
    return gatilho.hasAttribute('data-orcamento') || gatilho.classList.contains('js-open-orcamento') ||
      gatilho.classList.contains('site-quote-button');
  }
  document.addEventListener('click', function (ev) {
    if (!(ev.target instanceof Element)) return;
    var gatilho = ev.target.closest('a, button');
    if (vaiParaFormulario(gatilho)) {
      ev.preventDefault();
      ev.stopImmediatePropagation();
      var nav = document.getElementById('menu-mobile'); if (nav && nav.contains(gatilho)) { var mb = document.querySelector('.site-menu-button'); if (mb) mb.click(); }
      abrirModal(gatilho);
    }
  }, true);

  window.DFariaOrcamento = { abrir: abrirModal, fechar: fecharModal, vaiParaFormulario: vaiParaFormulario, WHATSAPP_NUMERO: WHATSAPP_NUMERO };
})();
