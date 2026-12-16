/* D'Faria — script de TODAS as páginas (versão s40; o site não usa mais React).
   Medição: Consent Mode v2 + aviso de cookies, Google Analytics G-682595J4L0, Tag Manager GTM-5J2QDKBQ
   (só carrega depois do aceite; o Google Ads AW-18071475701 é destino DENTRO do GTM),
   origem do visitante (gclid/utm) e eventos clique_whatsapp / envio_orcamento / clique_telefone no dataLayer.
   Também: menu do celular, ampliar foto, filtros da galeria,
   animações de entrada, vídeos leves (carregam depois da página). */

/* =====================================================================
   CONFIGURAÇÃO — o Cristiano (ou quem ajudar) só mexe AQUI.
   Deixe '' (vazio) o que ainda não existe: fica desligado, sem erro.
   ===================================================================== */
window.DFARIA_CFG = window.DFARIA_CFG || {
  GA4: 'G-682595J4L0',
  GTM: 'GTM-5J2QDKBQ',        /* contêiner do Tag Manager. Também está no <head> de cada página (trecho dfaria-gtm-head). */
  /* Google Ads AW-18071475701: NÃO colocar aqui. Ele é destino dentro do GTM; uma 2ª tag duplicaria. */
  PRAZO_RESPOSTA_HORAS: 0,    /* PENDENTE: ex. 4 -> "Retornamos em até 4 horas úteis". 0 = não mostra número */
  HORARIO: '09:00 às 17:00',
  GOOGLE_NOTA: '5,0',         /* nota no Perfil da Empresa no Google (conferida em 16/12/2026) */
  GOOGLE_AVALIACOES: 61,      /* total de avaliações no Google (conferido em 16/12/2026). Atualize só aqui. */
  GOOGLE_PERFIL: 'https://maps.app.goo.gl/XxvD7fj4kPPdrWEh6'
};

(function () {
  'use strict';
  var CFG = window.DFARIA_CFG;
  var GA = CFG.GA4;
  var ZAP = '5515996834734';
  var BTN = 'inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium cursor-pointer transition-colors focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 disabled:cursor-not-allowed [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0 ';
  var BTN_PRIMARIO = BTN + 'bg-primary text-primary-foreground shadow hover:bg-primary/90 h-9 px-4 py-2';
  var ICONE_X = '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-x" aria-hidden="true"><path d="M18 6 6 18"></path><path d="m6 6 12 12"></path></svg>';
  var ICONE_MENU = '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-menu" aria-hidden="true"><path d="M4 5h16"></path><path d="M4 12h16"></path><path d="M4 19h16"></path></svg>';

  /* ---------- armazenamento seguro (navegador sem localStorage não quebra nada) ---------- */
  function ler(st, k) { try { return JSON.parse(window[st].getItem(k) || 'null'); } catch (e) { return null; } }
  function gravar(st, k, v) { try { window[st].setItem(k, JSON.stringify(v)); } catch (e) {} }

  /* ---------- Duas filas separadas (correção de 16/12: eventos em dobro no Tag Manager) ----------
     window.dataLayer = fila do Tag Manager: consentimento + 1 objeto {event, tipo_acao, pagina} por ação.
     window.dfariaGA  = fila só do Google Analytics 4 (gtag.js carregado com &l=dfariaGA).
     Antes os comandos gtag('event', ...) do GA4 iam para window.dataLayer e o GTM os tratava como um
     2º evento com o mesmo nome (e reprocessava, ao carregar, os cliques feitos antes do aceite). */
  window.dataLayer = window.dataLayer || [];
  window.dfariaGA = window.dfariaGA || [];
  function gtag() { window.dfariaGA.push(arguments); } /* GA4. Sempre arguments: array não chega ao GA4 */
  function gtm() { window.dataLayer.push(arguments); } /* comandos de consentimento para o Tag Manager */
  window.gtag = gtag; /* usado pelo simulador dos cardápios (só GA4) */

  /* ---------- Consent Mode v2: tudo NEGADO até a pessoa aceitar (LGPD), nas duas filas ---------- */
  var CONSENT_KEY = 'dfaria_cookies_v1';
  var escolha = ler('localStorage', CONSENT_KEY); /* {v:'aceito'|'recusado', ts} */
  var NEGADO = { ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied', analytics_storage: 'denied' };
  var LIBERADO = { ad_storage: 'granted', ad_user_data: 'granted', ad_personalization: 'granted', analytics_storage: 'granted' };
  function consentimentoInicial(f) {
    f('consent', 'default', Object.assign({ wait_for_update: 500 }, NEGADO));
    f('set', 'ads_data_redaction', true);
    f('set', 'url_passthrough', true); /* mantém o gclid entre páginas mesmo sem cookie */
    if (escolha && escolha.v === 'aceito') f('consent', 'update', LIBERADO);
  }
  if (!window.__dfariaConsent) { window.__dfariaConsent = true; consentimentoInicial(gtm); } /* o <head> já faz; aqui é garantia */
  if (!window.__dfariaConsentGA) { window.__dfariaConsentGA = true; consentimentoInicial(gtag); }

  /* ---------- Google Analytics 4, na fila própria (dfariaGA) ---------- */
  if (!document.getElementById('dfaria-google-analytics')) {
    var s = document.createElement('script');
    s.id = 'dfaria-google-analytics'; s.async = true;
    s.src = 'https://www.googletagmanager.com/gtag/js?id=' + GA + '&l=dfariaGA';
    document.head.appendChild(s);
    gtag('js', new Date());
  }
  var caminho = location.pathname;
  try { caminho = decodeURIComponent(caminho); } catch (e) {}
  gtag('config', GA, { page_path: caminho });

  /* ---------- Google Tag Manager: SÓ depois do aceite de cookies, uma única vez por página ----------
     Quem já aceitou: o trecho do <head> carrega na hora (aqui é só a garantia).
     Quem aceita agora: carrega no clique em "Aceitar". Quem recusou ou não respondeu: não carrega. */
  function aceitou() { return !!(escolha && escolha.v === 'aceito'); }
  function carregarGTM() {
    if (!aceitou() || !/^GTM-[A-Z0-9]+$/.test(CFG.GTM || '') || document.getElementById('dfaria-gtm')) return;
    window.dataLayer.push({ 'gtm.start': Date.now(), event: 'gtm.js' });
    var g = document.createElement('script');
    g.id = 'dfaria-gtm'; g.async = true;
    g.src = 'https://www.googletagmanager.com/gtm.js?id=' + CFG.GTM;
    document.head.appendChild(g);
  }
  carregarGTM();

  /* ---------- Origem do visitante (anúncio/campanha) ----------
     Guarda gclid/utm na sessão (vale entre páginas). Só guarda por 90 dias no aparelho se a pessoa aceitar cookies.
     Vai junto no pedido de orçamento (e-mail interno) para saber qual palavra-chave virou cliente. */
  var ORIG_KEY = 'dfaria_origem_v1';
  var CAMPOS = ['gclid', 'gbraid', 'wbraid', 'utm_source', 'utm_medium', 'utm_campaign', 'utm_term', 'utm_content'];
  function origemSalva() {
    var o = ler('sessionStorage', ORIG_KEY) || ler('localStorage', ORIG_KEY);
    if (o && o.ts && Date.now() - o.ts > 90 * 864e5) o = null;
    return o;
  }
  (function capturar() {
    var q; try { q = new URLSearchParams(location.search); } catch (e) { return; }
    var nova = {}, tem = false;
    CAMPOS.forEach(function (c) { var v = q.get(c); if (v) { nova[c] = String(v).slice(0, 150); tem = true; } });
    var atual = origemSalva();
    var ref = '';
    try { if (document.referrer && new URL(document.referrer).host !== location.host) ref = new URL(document.referrer).host; } catch (e) {}
    if (tem) {
      nova.entrada = caminho; nova.ref = ref; nova.ts = Date.now();
      atual = nova;
    } else if (!atual) {
      atual = { entrada: caminho, ref: ref, ts: Date.now() };
    } else return void gravar('sessionStorage', ORIG_KEY, atual);
    gravar('sessionStorage', ORIG_KEY, atual);
    if (escolha && escolha.v === 'aceito') gravar('localStorage', ORIG_KEY, atual);
  })();
  function veioDoGoogleAds(o) {
    return !!(o && (o.gclid || o.gbraid || o.wbraid || (/google/i.test(o.utm_source || '') && /cpc|ppc|paid|pago/i.test(o.utm_medium || ''))));
  }
  window.DFariaOrigem = {
    dados: function () { return origemSalva() || {}; },
    /* frase curta para o WhatsApp (sem poluir): só quando veio de anúncio/campanha */
    codigoCurto: function () {
      var o = origemSalva();
      if (veioDoGoogleAds(o)) return 'Vim pelo Google';
      if (o && o.utm_source) return 'Vim pelo ' + String(o.utm_source).slice(0, 30);
      return '';
    },
    /* texto completo para o aviso interno (e-mail) */
    resumo: function () {
      var o = origemSalva() || {};
      var l = [];
      l.push('Canal: ' + (veioDoGoogleAds(o) ? 'Google Ads (anúncio)' : o.utm_source ? 'Campanha ' + o.utm_source + (o.utm_medium ? ' / ' + o.utm_medium : '') : o.ref ? 'Veio de ' + o.ref : 'Direto ou busca orgânica'));
      if (o.utm_campaign) l.push('Campanha: ' + o.utm_campaign);
      if (o.utm_term) l.push('Palavra-chave: ' + o.utm_term);
      if (o.utm_content) l.push('Anúncio: ' + o.utm_content);
      if (o.gclid) l.push('gclid: ' + o.gclid);
      if (o.gbraid) l.push('gbraid: ' + o.gbraid);
      if (o.wbraid) l.push('wbraid: ' + o.wbraid);
      l.push('Página de entrada: ' + (o.entrada || caminho));
      return l.join('\n');
    }
  };

  /* ---------- Eventos de conversão, sem disparo duplicado ----------
     dataLayer (Tag Manager): { event, tipo_acao, pagina } e NADA mais (sem nome, telefone, gclid, nº do pedido).
     GA4: o mesmo evento na fila própria (dfariaGA), que o Tag Manager não lê.
     clique_whatsapp e clique_telefone: 1 por sessão. envio_orcamento: 1 por pedido enviado com sucesso.
     Uma trava para cada destino:
     - GA4: 1 por sessão/pedido, com ou sem aceite (sem aceite vai sem cookie, pelo Consent Mode).
     - Tag Manager: só ações feitas DEPOIS do aceite; uma ação antes do aceite não entra na fila do GTM,
       então nada é reenviado quando o gtm.js carrega, e não impede a próxima ação já com aceite. */
  function conversao(nome, tipo, chave) {
    var k = 'dfaria_conv_' + nome + (chave ? '_' + chave : '');
    var foi = false;
    if (!ler('sessionStorage', k + '_ga4')) {
      gravar('sessionStorage', k + '_ga4', 1);
      gtag('event', nome, { tipo_acao: tipo, pagina: caminho });
      foi = true;
    }
    if (aceitou() && !ler('sessionStorage', k + '_gtm')) {
      gravar('sessionStorage', k + '_gtm', 1);
      window.dataLayer.push({ event: nome, tipo_acao: tipo, pagina: caminho });
      foi = true;
    }
    return foi;
  }
  function evento(nome, tipo) { gtag('event', nome, { tipo_acao: tipo, pagina: caminho }); } /* só GA4 */
  window.DFariaMedicao = { conversao: conversao, evento: evento };

  var RE_ZAP = /(?:wa\.me|api\.whatsapp\.com|web\.whatsapp\.com|whatsapp:)/i;
  /* no window (fase de captura) para rodar ANTES do orcamento-dfaria.js, que trata o clique no document.
     Desde 16/12 todo link de WhatsApp abre o WhatsApp direto (não passa mais pelo formulário).
     Só o botão "Solicite seu orçamento" que por acaso aponta para o WhatsApp abre o formulário. */
  window.addEventListener('click', function (ev) {
    var t = ev.target;
    if (!(t instanceof Element)) return;
    var el = t.closest('a, button');
    if (!el) return;
    var href = (el.getAttribute('href') || '').trim();
    var dentro = !!el.closest('.df-orc-modal, .df-orc-inline');
    var vaiProFormulario = !dentro && window.DFariaOrcamento && window.DFariaOrcamento.vaiParaFormulario && window.DFariaOrcamento.vaiParaFormulario(el);
    if (RE_ZAP.test(href) && !vaiProFormulario) {
      conversao('clique_whatsapp', dentro ? 'whatsapp_apos_formulario' : 'whatsapp');
    } else if (RE_ZAP.test(href)) {
      evento('abriu_orcamento', 'botao_orcamento');
    } else if (/^tel:/i.test(href)) {
      conversao('clique_telefone', 'telefone');
    } else if (!dentro && (el.hasAttribute('data-orcamento') || el.matches('.js-open-orcamento, .site-quote-button'))) {
      evento('abriu_orcamento', 'botao_orcamento');
    }
  }, true);

  /* ---------- aviso de cookies: pequeno, no rodapé, NUNCA bloqueia orçamento nem WhatsApp ---------- */
  function decidir(v) {
    gravar('localStorage', CONSENT_KEY, { v: v, ts: Date.now() });
    escolha = { v: v };
    if (v === 'aceito') { gtag('consent', 'update', LIBERADO); gtm('consent', 'update', LIBERADO); var o = origemSalva(); if (o) gravar('localStorage', ORIG_KEY, o); carregarGTM(); }
    else { gtag('consent', 'update', NEGADO); gtm('consent', 'update', NEGADO); }
    var b = document.getElementById('df-cookies'); if (b) b.remove();
    document.documentElement.classList.remove('df-tem-cookies');
  }
  if (!escolha && !/^\/painel/.test(caminho)) {
    var avisoCookies = function () {
      if (document.getElementById('df-cookies')) return;
      var b = document.createElement('div');
      b.id = 'df-cookies'; b.setAttribute('role', 'region'); b.setAttribute('aria-label', 'Aviso de cookies');
      b.innerHTML = '<p>Cookies de medição. <a href="/politica-de-privacidade">Saiba mais</a></p>' +
        '<div><button type="button" data-c="recusado">Recusar</button><button type="button" data-c="aceito" class="df-cookies-ok">Aceitar</button></div>';
      b.addEventListener('click', function (e) { var x = e.target.closest && e.target.closest('button[data-c]'); if (x) decidir(x.getAttribute('data-c')); });
      document.body.appendChild(b);
      document.documentElement.classList.add('df-tem-cookies');
    };
    if (document.body) avisoCookies(); else document.addEventListener('DOMContentLoaded', avisoCookies);
  }
  window.DFariaCookies = { aceitar: function () { decidir('aceito'); }, recusar: function () { decidir('recusado'); } };

  /* ---------- números do Google (nota e total de avaliações) vêm da CONFIGURAÇÃO acima ---------- */
  document.querySelectorAll('[data-google-avaliacoes]').forEach(function (e) { e.textContent = String(CFG.GOOGLE_AVALIACOES); });
  document.querySelectorAll('[data-google-nota]').forEach(function (e) { e.textContent = CFG.GOOGLE_NOTA; });

  /* ---------- vídeos leves: só carregam DEPOIS da página (não atrasam o conteúdo no celular) ----------
     <video data-video-celular="..540p.mp4" data-video-desktop="..720p.mp4" poster=".."> */
  function ligarVideos() {
    var con = navigator.connection || {};
    if (con.saveData || /(^|-)2g$/.test(con.effectiveType || '')) return; /* internet fraca: fica só a foto */
    document.querySelectorAll('video[data-video-celular]').forEach(function (v) {
      var src = window.matchMedia('(max-width: 767px)').matches ? v.getAttribute('data-video-celular') : (v.getAttribute('data-video-desktop') || v.getAttribute('data-video-celular'));
      if (!src || v.getAttribute('src')) return;
      v.muted = true; v.setAttribute('muted', '');
      v.addEventListener('playing', function () { v.classList.add('df-tocando'); });
      v.src = src;
      var p = v.play(); if (p && p['catch']) p['catch'](function () {});
    });
  }
  if (document.readyState === 'complete') setTimeout(ligarVideos, 300);
  else window.addEventListener('load', function () { setTimeout(ligarVideos, 300); });

  /* ---------- menu do celular ---------- */
  var header = document.querySelector('header.site-header');
  var botaoMenu = header && header.querySelector('.site-menu-button');
  function fecharMenu() {
    var nav = document.getElementById('menu-mobile');
    if (nav) nav.remove();
    if (!botaoMenu) return;
    botaoMenu.setAttribute('aria-expanded', 'false');
    botaoMenu.setAttribute('aria-label', 'Abrir menu');
    botaoMenu.innerHTML = ICONE_MENU;
  }
  function abrirMenu() {
    var nav = document.createElement('nav');
    nav.id = 'menu-mobile'; nav.className = 'site-mobile-nav';
    nav.setAttribute('aria-label', 'Navegação no celular');
    header.querySelectorAll('.site-desktop-nav > a').forEach(function (a) {
      var b = document.createElement('a');
      if (a.classList.contains('active')) { b.className = 'active'; }
      b.setAttribute('href', a.getAttribute('href'));
      if (a.hasAttribute('data-status')) b.setAttribute('data-status', a.getAttribute('data-status'));
      if (a.hasAttribute('aria-current')) b.setAttribute('aria-current', a.getAttribute('aria-current'));
      b.textContent = a.textContent;
      nav.appendChild(b);
    });
    var q = document.createElement('button');
    q.className = 'btn-dfaria-primario btn-dfaria--pequeno'; q.setAttribute('data-orcamento', 'menu-mobile'); q.textContent = 'Solicitar orçamento';
    nav.appendChild(q);
    header.appendChild(nav);
    botaoMenu.setAttribute('aria-expanded', 'true');
    botaoMenu.setAttribute('aria-label', 'Fechar menu');
    botaoMenu.innerHTML = ICONE_X;
  }
  if (botaoMenu) botaoMenu.addEventListener('click', function () {
    if (document.getElementById('menu-mobile')) fecharMenu(); else abrirMenu();
  });

  /* janela de orcamento unificada em assets/orcamento-dfaria.js */

  /* formulário de orçamento (janela e página /orcamento): assets/orcamento-dfaria.js */

  /* ---------- galeria: filtros por categoria ---------- */
  var filtroAtual = 'Todos';
  var botoesFiltro = Array.prototype.slice.call(document.querySelectorAll('main button[aria-pressed]'));
  function aplicarFiltro(nome) {
    filtroAtual = nome;
    botoesFiltro.forEach(function (b) { b.setAttribute('aria-pressed', b.textContent.trim() === nome ? 'true' : 'false'); });
    document.querySelectorAll('main button[data-categoria]').forEach(function (b) {
      b.style.display = (nome === 'Todos' || b.getAttribute('data-categoria') === nome) ? '' : 'none';
    });
  }
  botoesFiltro.forEach(function (b) {
    b.addEventListener('click', function () { fecharFoto(); aplicarFiltro(b.textContent.trim()); });
  });

  /* ---------- ampliar foto ---------- */
  var ICONE_ESQ = '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-chevron-left" aria-hidden="true"><path d="m15 18-6-6 6-6"></path></svg>';
  var ICONE_DIR = '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-chevron-right" aria-hidden="true"><path d="m9 18 6-6-6-6"></path></svg>';
  var foto = null;
  function fotosVisiveis() {
    var r = [];
    document.querySelectorAll('.original-site button:not([aria-pressed])').forEach(function (b) {
      if (b.style.display === 'none' || /orcamento|orçamento/i.test(b.textContent + ' ' + b.className)) return;
      var im = b.querySelector('img');
      if (im && im.getAttribute('src')) r.push({ src: im.getAttribute('src'), alt: im.getAttribute('alt') || '' });
    });
    document.querySelectorAll('[data-lightbox-src]').forEach(function (d) {
      r.push({ src: d.getAttribute('data-lightbox-src'), alt: d.getAttribute('data-lightbox-caption') || '' });
    });
    return r;
  }
  function mostrarFoto(f) {
    foto.atual = f;
    var fig = foto.dialogo.querySelector('figure');
    fig.querySelector('img').src = f.src; fig.querySelector('img').alt = f.alt;
    fig.querySelector('figcaption').textContent = f.alt;
    foto.dialogo.querySelector('.sr-only').textContent = f.alt || 'Foto do evento';
  }
  function andarFoto(passo) {
    if (!foto) return;
    var l = fotosVisiveis(); if (!l.length) return;
    var i = -1;
    for (var k = 0; k < l.length; k++) if (l[k].src === foto.atual.src) { i = k; break; }
    mostrarFoto(l[(i + passo + l.length) % l.length]);
  }
  function teclasFoto(ev) {
    if (!foto) return;
    if (ev.key === 'Escape') { ev.preventDefault(); fecharFoto(); }
    else if (ev.key === 'ArrowLeft') andarFoto(-1);
    else if (ev.key === 'ArrowRight') andarFoto(1);
  }
  function abrirFoto(f, origem) {
    if (foto) { mostrarFoto(f); return; }
    var fundo = document.createElement('div');
    fundo.className = 'df-dialog-overlay'; fundo.setAttribute('data-state', 'open');
    var d = document.createElement('div');
    d.setAttribute('role', 'dialog'); d.className = 'df-photo-dialog'; d.setAttribute('data-state', 'open'); d.tabIndex = -1;
    d.innerHTML = '<h2 class="sr-only"></h2><p class="sr-only">Fotografia de um evento D’Faria.</p>' +
      '<figure><img src="" alt=""><figcaption></figcaption></figure>' +
      '<button class="' + BTN + 'hover:bg-accent hover:text-accent-foreground h-9 w-9 df-photo-prev" aria-label="Foto anterior" type="button">' + ICONE_ESQ + '</button>' +
      '<button class="' + BTN + 'hover:bg-accent hover:text-accent-foreground h-9 w-9 df-photo-next" aria-label="Próxima foto" type="button">' + ICONE_DIR + '</button>' +
      '<button class="' + BTN + 'hover:bg-accent hover:text-accent-foreground h-9 w-9 df-dialog-close" aria-label="Fechar foto" type="button">' + ICONE_X + '</button>';
    document.body.appendChild(fundo); document.body.appendChild(d);
    foto = { fundo: fundo, dialogo: d, origem: origem, overflow: document.body.style.overflow, atual: f };
    document.body.style.overflow = 'hidden';
    mostrarFoto(f);
    fundo.addEventListener('click', fecharFoto);
    d.querySelector('.df-photo-prev').addEventListener('click', function () { andarFoto(-1); });
    d.querySelector('.df-photo-next').addEventListener('click', function () { andarFoto(1); });
    d.querySelector('.df-dialog-close').addEventListener('click', fecharFoto);
    document.addEventListener('keydown', teclasFoto, true);
    d.focus();
  }
  function fecharFoto() {
    if (!foto) return;
    foto.fundo.remove(); foto.dialogo.remove();
    document.body.style.overflow = foto.overflow;
    document.removeEventListener('keydown', teclasFoto, true);
    var o = foto.origem; foto = null;
    if (o && o.focus) o.focus();
  }
  document.addEventListener('click', function (ev) {
    if (!(ev.target instanceof Element) || ev.target.closest('.df-photo-dialog, .df-dialog-content')) return;
    var b = ev.target.closest('.original-site button:not([aria-pressed])');
    if (b && !/orcamento|orçamento/i.test(b.textContent + ' ' + b.className)) {
      var im = b.querySelector('img');
      if (im && im.getAttribute('src')) { abrirFoto({ src: im.getAttribute('src'), alt: im.getAttribute('alt') || '' }, b); return; }
    }
    var q = ev.target.closest('[data-lightbox-src]');
    if (q) abrirFoto({ src: q.getAttribute('data-lightbox-src'), alt: q.getAttribute('data-lightbox-caption') || '' }, q);
  });

  /* ---------- animações de entrada (mesmas regras do site) ---------- */
  (function () {
    if (!document.querySelector('.original-site')) return;
    if (window.matchMedia('(prefers-reduced-motion: reduce)').matches || !('IntersectionObserver' in window)) return;
    var obs = new IntersectionObserver(function (es) {
      es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('df-in'); obs.unobserve(e.target); } });
    }, { rootMargin: '0px 0px 80px 0px', threshold: 0.01 });
    var obsLinha = new IntersectionObserver(function (es) {
      es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.remove('df-line-wait'); obsLinha.unobserve(e.target); } });
    }, { threshold: 0.01 });
    var sel = '.original-site main section:not(:first-child) h2, .original-site main section:not(:first-child) .grid > a, .original-site main section:not(:first-child) .grid > article, .original-site main section:not(:first-child) figure, .original-site main section:not(:first-child) .grid > button:has(img), .original-site .df-city-list > li, .original-site .df-trust-quote';
    var els; try { els = document.querySelectorAll(sel); } catch (e) { els = document.querySelectorAll(sel.replace(', .original-site main section:not(:first-child) .grid > button:has(img)', '')); }
    document.querySelectorAll('.original-site .df-city-list > li').forEach(function (e, i) { e.style.setProperty('--i', String(i)); });
    els.forEach(function (e) {
      if (e.classList.contains('df-in')) return;
      if (e.getBoundingClientRect().top > window.innerHeight) e.classList.add('df-reveal');
      obs.observe(e);
    });
    document.querySelectorAll('.original-site main section:not(:first-child) span.h-px.bg-gold').forEach(function (e) {
      if (e.getBoundingClientRect().top > window.innerHeight) e.classList.add('df-line-wait');
      obsLinha.observe(e);
    });
  })();

  /* ---------- Sincronização ao vivo com Supabase (Tempo Real) ---------- */
  var SUPABASE_URL = 'https://gcwxhawqvtqhpoohihjo.supabase.co';
  var SUPABASE_KEY = 'sb_publishable_yeda5BcY2QZyBoVMi4r_0Q_Hbxc5Ex2';

  // Troca a foto pela do painel SÓ se a nova carregar. Se o endereço do painel estiver
  // errado (404), a foto que já está na página continua (evita foto quebrada).
  function trocarFotoSeCarregar(el, novaUrl, novoAlt) {
    if (!el || !novaUrl) return;
    var atual = el.getAttribute('src') || '';
    if (atual === novaUrl || el.src === novaUrl) { if (novoAlt) el.alt = novoAlt; return; }
    var teste = new Image();
    teste.onload = function () { el.src = novaUrl; if (novoAlt) el.alt = novoAlt; };
    teste.src = novaUrl;
  }

  function sincAoVivo() {
    var path = location.pathname.replace(/\/$/, '');
    var matchCardapio = path.match(/^\/cardapios\/([a-z0-9-]+)$/);

    if (matchCardapio) {
      var slug = matchCardapio[1];
      fetch(SUPABASE_URL + '/rest/v1/site_menus?slug=eq.' + encodeURIComponent(slug) + '&status=eq.publicado&select=*', {
        headers: { 'apikey': SUPABASE_KEY }
      })
      .then(function (r) { return r.json(); })
      .then(function (dados) {
        if (!dados || !dados.length) return;
        var menu = dados[0];

        // 1. Título do cardápio
        var h1 = document.querySelector('h1.df-page-title');
        if (h1 && menu.nome) {
          var p = menu.nome.trim().split(/\s+/);
          var n = Math.max(1, p.length - Math.ceil(p.length / 3));
          var a = p.slice(0, n).join(' '), b = p.slice(n).join(' ');
          h1.innerHTML = a + (p.length > 1 ? ' ' : '') + '<span class="df-page-title-accent">' + b + '</span>';
        }

        // 2. Sobretítulo
        var sobre = document.querySelector('.df-unified-text p.text-green');
        if (sobre && menu.sobretitulo) sobre.textContent = menu.sobretitulo;

        // 3. Resumo
        var resumo = document.querySelector('.df-unified-text p.text-stone');
        if (resumo && menu.resumo) resumo.textContent = menu.resumo;

        // 4. Foto de Capa
        var img = document.querySelector('img.df-unified-backdrop');
        if (img && menu.foto_capa && menu.foto_capa.src) {
          trocarFotoSeCarregar(img, menu.foto_capa.src, menu.foto_capa.alt);
        }

        // 5. Seções e Pratos
        var grid = document.querySelector('section.bg-ivory div.grid.gap-8');
        if (grid && menu.secoes && Array.isArray(menu.secoes)) {
          var htmlSecoes = menu.secoes.map(function (sec, i) {
            var itensHtml = (sec.itens || []).map(function (it) {
              return '<li class="flex gap-3 text-[0.95rem] leading-relaxed text-stone text-pretty"><span aria-hidden="true" class="mt-2.5 h-1 w-1 shrink-0 rounded-full bg-gold"></span>' + it + '</li>';
            }).join('');
            return '<div class="transition-all duration-700 ease-out translate-y-0 opacity-100"' + (i % 2 ? ' style="transition-delay:80ms"' : '') + '><div class="h-full rounded-3xl bg-sand/60 p-7 ring-1 ring-graphite/5 lg:p-8"><h2 class="font-display text-lg font-medium tracking-tight text-graphite">' + sec.titulo + '</h2><span aria-hidden="true" class="mt-3 block h-px w-12 bg-gold/70"></span><ul class="mt-5 space-y-3">' + itensHtml + '</ul></div></div>';
          }).join('');
          grid.innerHTML = htmlSecoes;
        }
      })
      ['catch'](function () {});
    }

    if (path === '/cardapios') {
      fetch(SUPABASE_URL + '/rest/v1/site_menus?status=eq.publicado&order=ordem.asc&select=*', {
        headers: { 'apikey': SUPABASE_KEY }
      })
      .then(function (r) { return r.json(); })
      .then(function (menus) {
        if (!menus || !menus.length) return;
        menus.forEach(function (m) {
          var link = document.querySelector('a[href="/cardapios/' + m.slug + '"]');
          if (!link) return;
          var h3 = link.querySelector('h3');
          if (h3 && m.cartao && m.cartao.titulo) h3.textContent = m.cartao.titulo;
          var p = link.querySelector('p');
          if (p && m.cartao && m.cartao.resumo) p.textContent = m.cartao.resumo;
          var im = link.querySelector('img');
          if (im && m.cartao && m.cartao.imagem && m.cartao.imagem.src) trocarFotoSeCarregar(im, m.cartao.imagem.src);
        });
      })
      ['catch'](function () {});
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', sincAoVivo);
  } else {
    sincAoVivo();
  }
})();
