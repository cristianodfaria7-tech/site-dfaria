/* Modal Único de Orçamento D'Faria — Delegação global, validação, rascunho e envio WhatsApp */
(function () {
  'use strict';

  var WHATSAPP_NUMERO = '5515996834734';
  var STORAGE_KEY = 'dfaria_orcamento_rascunho_v1';

  var TIPOS_EVENTO = [
    'Casamento',
    'Aniversário',
    'Confraternização de empresa',
    'Coffee break',
    'Evento em condomínio',
    'Outro'
  ];

  var CARDAPIOS_INTERESSE = [
    'Churrasco',
    'Ilhas de frios',
    'Finger foods',
    'Jantar',
    'Coffee break',
    'Ainda não sei'
  ];

  var modal = null;
  var quemAbriu = null;
  var origemAtual = 'site';

  function hojeISO() {
    var d = new Date();
    var m = String(d.getMonth() + 1).padStart(2, '0');
    var dia = String(d.getDate()).padStart(2, '0');
    return d.getFullYear() + '-' + m + '-' + dia;
  }

  function dataBR(iso) {
    if (!/^\d{4}-\d{2}-\d{2}$/.test(iso || '')) return iso || '';
    var p = iso.split('-');
    return p[2] + '/' + p[1] + '/' + p[0];
  }

  function formatarTelefone(v) {
    var n = String(v || '').replace(/\D/g, '').slice(0, 11);
    if (n.length <= 2) return n ? '(' + n : '';
    if (n.length <= 6) return '(' + n.slice(0, 2) + ') ' + n.slice(2);
    if (n.length <= 10) return '(' + n.slice(0, 2) + ') ' + n.slice(2, 6) + '-' + n.slice(6);
    return '(' + n.slice(0, 2) + ') ' + n.slice(2, 7) + '-' + n.slice(7);
  }

  function lerRascunho() {
    try {
      var raw = localStorage.getItem(STORAGE_KEY);
      return raw ? JSON.parse(raw) : {};
    } catch (e) {
      return {};
    }
  }

  function salvarRascunho(dados) {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(dados));
    } catch (e) {}
  }

  function limparRascunho() {
    try {
      localStorage.removeItem(STORAGE_KEY);
    } catch (e) {}
  }

  function inferirCardapioPorPagina() {
    var p = (location.pathname || '').toLowerCase();
    if (/churrasco|parrilla|costela/.test(p)) return 'Churrasco';
    if (/frios/.test(p)) return 'Ilhas de frios';
    if (/finger/.test(p)) return 'Finger foods';
    if (/jantar|almoco|massa|feijoada/.test(p)) return 'Jantar';
    if (/coffee|cafe|brunch/.test(p)) return 'Coffee break';
    return '';
  }

  function inferirOrigem(el) {
    if (el && el.getAttribute && el.getAttribute('data-orcamento')) {
      return el.getAttribute('data-orcamento');
    }
    var path = decodeURIComponent(location.pathname || '/');
    var txt = (el && (el.textContent || el.getAttribute('aria-label') || '') || '').trim().slice(0, 40);
    return path + (txt ? ' — ' + txt : '');
  }

  function validarCampo(nome, valor) {
    var v = String(valor || '').trim();
    if (nome === 'nome') {
      if (v.length < 2) return 'Por favor, informe seu nome completo.';
    } else if (nome === 'whatsapp') {
      var dig = v.replace(/\D/g, '');
      if (dig.length < 10 || dig.length > 11) return 'Informe um WhatsApp ou telefone válido com DDD.';
    } else if (nome === 'tipo_evento') {
      if (!v) return 'Escolha o tipo de evento.';
    } else if (nome === 'data_evento') {
      if (!/^\d{4}-\d{2}-\d{2}$/.test(v)) return 'Informe a data prevista do evento.';
      if (v < hojeISO()) return 'A data do evento não pode estar no passado.';
    } else if (nome === 'local') {
      if (v.length < 2) return 'Informe a cidade ou local do evento.';
    } else if (nome === 'convidados') {
      var n = Number(v);
      if (!Number.isInteger(n) || n < 1 || n > 100000) return 'Informe o número aproximado de convidados.';
    }
    return '';
  }

  function focaveis(root) {
    return Array.prototype.filter.call(
      root.querySelectorAll('a[href], button:not([disabled]), input:not([type="hidden"]):not([disabled]), select:not([disabled]), textarea:not([disabled])'),
      function (el) { return el.offsetParent !== null; }
    );
  }

  function fecharModal() {
    if (!modal) return;
    var overlay = modal.overlay;
    overlay.classList.remove('is-open');
    document.body.style.overflow = modal.prevOverflow;
    document.removeEventListener('keydown', onKeyDown, true);
    var destino = quemAbriu;
    modal = null;
    setTimeout(function () {
      if (overlay.parentNode) overlay.parentNode.removeChild(overlay);
      if (destino && destino.focus) destino.focus();
    }, 220);
  }

  function onKeyDown(ev) {
    if (!modal) return;
    if (ev.key === 'Escape') {
      ev.preventDefault();
      fecharModal();
      return;
    }
    if (ev.key !== 'Tab') return;
    var els = focaveis(modal.box);
    if (!els.length) return;
    var i = els.indexOf(document.activeElement);
    if (ev.shiftKey && (i <= 0)) {
      ev.preventDefault();
      els[els.length - 1].focus();
    } else if (!ev.shiftKey && (i === -1 || i === els.length - 1)) {
      ev.preventDefault();
      els[0].focus();
    }
  }

  function montarMensagem(d) {
    var linhas = [
      'Olá, Chef Cristiano! Gostaria de solicitar um orçamento com a D’Faria Gastronomia:',
      '',
      '• Nome: ' + d.nome,
      '• WhatsApp/Telefone: ' + d.whatsapp,
      '• Tipo de evento: ' + d.tipo_evento,
      '• Data do evento: ' + dataBR(d.data_evento),
      '• Cidade/Local: ' + d.local,
      '• Convidados: ' + d.convidados,
      '• Cardápio de interesse: ' + (d.cardapio || 'Ainda não sei')
    ];
    if (d.mensagem) linhas.push('• Mensagem: ' + d.mensagem);
    linhas.push('', 'Origem: ' + origemAtual);
    return linhas.join('\n');
  }

  function abrirModal(origemEl) {
    if (modal) return;
    quemAbriu = origemEl || document.activeElement;
    origemAtual = inferirOrigem(origemEl);

    var rasc = lerRascunho();
    var cardDefault = rasc.cardapio || inferirCardapioPorPagina() || 'Ainda não sei';

    var overlay = document.createElement('div');
    overlay.className = 'df-orc-overlay';

    var box = document.createElement('div');
    box.className = 'df-orc-modal';
    box.setAttribute('role', 'dialog');
    box.setAttribute('aria-modal', 'true');
    box.setAttribute('aria-labelledby', 'df-orc-titulo');
    box.setAttribute('aria-describedby', 'df-orc-sub');
    box.tabIndex = -1;

    var optsTipo = ['<option value="">Selecione...</option>'].concat(
      TIPOS_EVENTO.map(function (t) {
        return '<option value="' + t + '"' + (rasc.tipo_evento === t ? ' selected' : '') + '>' + t + '</option>';
      })
    ).join('');

    var optsCard = CARDAPIOS_INTERESSE.map(function (c) {
      return '<option value="' + c + '"' + (cardDefault === c ? ' selected' : '') + '>' + c + '</option>';
    }).join('');

    box.innerHTML =
      '<div class="df-orc-header">' +
        '<div>' +
          '<p class="df-orc-eyebrow">D’Faria Gastronomia e Eventos</p>' +
          '<h2 id="df-orc-titulo" class="df-orc-title">Solicite seu orçamento</h2>' +
          '<p id="df-orc-sub" class="df-orc-sub">Preencha os detalhes abaixo para prepararmos sua proposta personalizada.</p>' +
        '</div>' +
        '<button type="button" class="df-orc-close" aria-label="Fechar janela de orçamento">' +
          '<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18"/><path d="m6 6 12 12"/></svg>' +
        '</button>' +
      '</div>' +
      '<form class="df-orc-form" novalidate>' +
        '<div class="df-orc-grid">' +
          '<div class="df-orc-field df-orc-field--wide" data-field="nome">' +
            '<label for="df-orc-nome">Nome completo *</label>' +
            '<input id="df-orc-nome" name="nome" type="text" required autocomplete="name" placeholder="Seu nome" value="' + (rasc.nome || '').replace(/"/g, '&quot;') + '">' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="whatsapp">' +
            '<label for="df-orc-whats">WhatsApp / telefone *</label>' +
            '<input id="df-orc-whats" name="whatsapp" type="tel" required autocomplete="tel" placeholder="(15) 99999-9999" maxlength="15" value="' + (rasc.whatsapp || '').replace(/"/g, '&quot;') + '">' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="tipo_evento">' +
            '<label for="df-orc-tipo">Tipo de evento *</label>' +
            '<select id="df-orc-tipo" name="tipo_evento" required>' + optsTipo + '</select>' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="data_evento">' +
            '<label for="df-orc-data">Data do evento *</label>' +
            '<input id="df-orc-data" name="data_evento" type="date" required min="' + hojeISO() + '" value="' + (rasc.data_evento || '').replace(/"/g, '&quot;') + '">' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="convidados">' +
            '<label for="df-orc-conv">Número de convidados *</label>' +
            '<input id="df-orc-conv" name="convidados" type="number" min="1" max="100000" step="1" required placeholder="Ex.: 80" value="' + (rasc.convidados || '').replace(/"/g, '&quot;') + '">' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="local">' +
            '<label for="df-orc-local">Cidade / local do evento *</label>' +
            '<input id="df-orc-local" name="local" type="text" required placeholder="Ex.: Cesário Lange — Chácara" value="' + (rasc.local || '').replace(/"/g, '&quot;') + '">' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field" data-field="cardapio">' +
            '<label for="df-orc-cardapio">Cardápio de interesse</label>' +
            '<select id="df-orc-cardapio" name="cardapio">' + optsCard + '</select>' +
            '<span class="df-orc-err" aria-live="polite"></span>' +
          '</div>' +
          '<div class="df-orc-field df-orc-field--wide" data-field="mensagem">' +
            '<label for="df-orc-msg">Mensagem (opcional)</label>' +
            '<textarea id="df-orc-msg" name="mensagem" rows="2" placeholder="Observações, horário ou preferências...">' + (rasc.mensagem || '').replace(/</g, '&lt;') + '</textarea>' +
          '</div>' +
        '</div>' +
        '<div class="df-orc-actions">' +
          '<button type="submit" class="btn-dfaria-primario df-orc-submit">Preparar orçamento no WhatsApp</button>' +
          '<p class="df-orc-privacy">Seus dados são usados apenas para preparar o seu orçamento.</p>' +
        '</div>' +
      '</form>';

    overlay.appendChild(box);
    document.body.appendChild(overlay);
    modal = { overlay: overlay, box: box, prevOverflow: document.body.style.overflow };
    document.body.style.overflow = 'hidden';

    requestAnimationFrame(function () {
      overlay.classList.add('is-open');
    });

    overlay.addEventListener('click', function (ev) {
      if (ev.target === overlay) fecharModal();
    });
    box.querySelector('.df-orc-close').addEventListener('click', fecharModal);
    document.addEventListener('keydown', onKeyDown, true);

    var form = box.querySelector('.df-orc-form');
    var telInput = form.querySelector('#df-orc-whats');
    telInput.addEventListener('input', function () {
      telInput.value = formatarTelefone(telInput.value);
    });

    function lerDadosForm() {
      var fd = new FormData(form);
      return {
        nome: String(fd.get('nome') || '').trim(),
        whatsapp: String(fd.get('whatsapp') || '').trim(),
        tipo_evento: String(fd.get('tipo_evento') || '').trim(),
        data_evento: String(fd.get('data_evento') || '').trim(),
        local: String(fd.get('local') || '').trim(),
        convidados: String(fd.get('convidados') || '').trim(),
        cardapio: String(fd.get('cardapio') || '').trim(),
        mensagem: String(fd.get('mensagem') || '').trim()
      };
    }

    function mostrarErroCampo(nome, msg) {
      var wrap = form.querySelector('[data-field="' + nome + '"]');
      if (!wrap) return;
      wrap.classList.toggle('has-error', !!msg);
      var span = wrap.querySelector('.df-orc-err');
      if (span) span.textContent = msg;
    }

    form.addEventListener('input', function (ev) {
      var t = ev.target;
      if (!t || !t.name) return;
      salvarRascunho(lerDadosForm());
      if (t.name !== 'mensagem' && t.name !== 'cardapio') {
        mostrarErroCampo(t.name, validarCampo(t.name, t.value));
      }
    });
    form.addEventListener('change', function (ev) {
      var t = ev.target;
      if (!t || !t.name) return;
      salvarRascunho(lerDadosForm());
      if (t.name !== 'mensagem' && t.name !== 'cardapio') {
        mostrarErroCampo(t.name, validarCampo(t.name, t.value));
      }
    });

    form.addEventListener('submit', function (ev) {
      ev.preventDefault();
      var dados = lerDadosForm();
      var obrigatorios = ['nome', 'whatsapp', 'tipo_evento', 'data_evento', 'local', 'convidados'];
      var primeiroInvalido = null;
      obrigatorios.forEach(function (campo) {
        var err = validarCampo(campo, dados[campo]);
        mostrarErroCampo(campo, err);
        if (err && !primeiroInvalido) primeiroInvalido = form.querySelector('[name="' + campo + '"]');
      });
      if (primeiroInvalido) {
        primeiroInvalido.focus();
        return;
      }

      var msg = montarMensagem(dados);
      var encoded = encodeURIComponent(msg);
      var urlApp = 'https://wa.me/' + WHATSAPP_NUMERO + '?text=' + encoded;
      var urlWeb = 'https://web.whatsapp.com/send?phone=' + WHATSAPP_NUMERO + '&text=' + encoded;

      /* Conversão do Google Ads (via GA4): só aqui, depois da validação passar.
         LGPD: nenhum dado pessoal, só o tipo da ação e a página. gtag vem do paginas-estaticas-sNN.js */
      if (typeof window.gtag === 'function') {
        var pagina = location.pathname;
        try { pagina = decodeURIComponent(pagina); } catch (e) {}
        window.gtag('event', 'envio_orcamento', { tipo_acao: 'orcamento_janela', pagina: pagina });
      }

      try {
        fetch('/api/enviar-orcamento.php', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            nome: dados.nome, whatsapp: dados.whatsapp, email: '',
            data_evento: dados.data_evento, convidados: Number(dados.convidados),
            local: dados.local, tipo_evento: dados.tipo_evento,
            servicos: dados.cardapio, mensagem: dados.mensagem,
            origem: origemAtual, website: ''
          }),
          keepalive: true
        })['catch'](function () {});
      } catch (e) {}

      limparRascunho();

      var sent = document.createElement('div');
      sent.className = 'df-orc-sent';
      sent.innerHTML =
        '<p class="df-orc-sub" style="margin-bottom:0.85rem;">Tudo pronto! Confira o resumo da sua mensagem e escolha como abrir no WhatsApp:</p>' +
        '<div class="df-orc-sent-box"></div>' +
        '<div class="df-orc-sent-btns">' +
          '<a class="btn-dfaria-primario df-orc-link-app" target="_blank" rel="noopener noreferrer">Abrir no WhatsApp</a>' +
          '<a class="btn-dfaria-secundario df-orc-link-web df-orc-web-only" target="_blank" rel="noopener noreferrer">Usar WhatsApp Web</a>' +
        '</div>';
      sent.querySelector('.df-orc-sent-box').textContent = msg;
      sent.querySelector('.df-orc-link-app').href = urlApp;
      sent.querySelector('.df-orc-link-web').href = urlWeb;

      form.replaceWith(sent);
      sent.querySelector('.df-orc-link-app').focus();
    });

    var nomeInput = form.querySelector('#df-orc-nome');
    if (nomeInput) nomeInput.focus();
  }

  /* Delegação global de eventos: QUALQUER botão de orçamento ou link WhatsApp abre o modal */
  document.addEventListener('click', function (ev) {
    if (!(ev.target instanceof Element)) return;
    if (ev.target.closest('.df-orc-modal')) return;

    var gatilho = ev.target.closest('a, button');
    if (!gatilho) return;
    if (gatilho.classList.contains('site-menu-button') || gatilho.classList.contains('df-gal-filter-btn')) return;

    var href = gatilho.getAttribute('href') || '';
    var isWa = /(?:wa\.me|api\.whatsapp\.com|web\.whatsapp\.com|whatsapp:\/\/)/i.test(href);
    var isOrc = gatilho.hasAttribute('data-orcamento') ||
      gatilho.classList.contains('js-open-orcamento') ||
      gatilho.classList.contains('site-quote-button') ||
      gatilho.classList.contains('df-sim-zap') ||
      gatilho.classList.contains('df-gallery-cta-whatsapp');

    if (isWa || isOrc) {
      ev.preventDefault();
      ev.stopImmediatePropagation();
      abrirModal(gatilho);
    }
  }, true);

  window.DFariaOrcamento = { abrir: abrirModal, fechar: fecharModal, WHATSAPP_NUMERO: WHATSAPP_NUMERO };
})();
