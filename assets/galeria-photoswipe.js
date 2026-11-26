/* Galeria D'Faria — Filtros suaves, animação ao rolar e PhotoSwipe 5 (Zoom, Legenda, Contador e Miniaturas) */
(function () {
  'use strict';

  var reduzMovimento = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var galerias = Array.prototype.slice.call(document.querySelectorAll('.df-gallery-masonry'));
  if (!galerias.length) return;

  /* ---------- 1. Animação suave ao rolar a página ---------- */
  var obs = null;
  if (!reduzMovimento && 'IntersectionObserver' in window) {
    obs = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.remove('df-gal-wait');
          entry.target.classList.add('df-gal-in');
          obs.unobserve(entry.target);
        }
      });
    }, { rootMargin: '0px 0px 60px 0px', threshold: 0.01 });
  }

  galerias.forEach(function (gal) {
    gal.querySelectorAll('.df-gallery-item').forEach(function (item) {
      if (obs && item.getBoundingClientRect().top > window.innerHeight * 0.95) {
        item.classList.add('df-gal-wait');
        obs.observe(item);
      } else {
        item.classList.add('df-gal-in');
      }
    });
  });

  /* ---------- 2. Filtros em pílula com fade suave ---------- */
  var botoesFiltro = Array.prototype.slice.call(document.querySelectorAll('.df-gal-filter-btn'));
  var galPrincipal = document.getElementById('df-galeria-principal') || galerias[0];

  function aplicarFiltro(categoria) {
    botoesFiltro.forEach(function (b) {
      var ativo = b.getAttribute('data-filter') === categoria;
      b.setAttribute('aria-pressed', ativo ? 'true' : 'false');
    });

    if (!galPrincipal) return;
    var aplicar = function () {
      galPrincipal.querySelectorAll('.df-gallery-item').forEach(function (item) {
        var cat = item.getAttribute('data-categoria') || '';
        var visivel = categoria === 'Todos' || cat === categoria;
        item.classList.toggle('df-gal-hidden', !visivel);
        if (visivel) {
          item.classList.remove('df-gal-wait');
          item.classList.add('df-gal-in');
        }
      });
    };

    if (reduzMovimento) {
      aplicar();
      return;
    }

    galPrincipal.classList.add('df-gal-fading');
    setTimeout(function () {
      aplicar();
      galPrincipal.classList.remove('df-gal-fading');
    }, 150);
  }

  botoesFiltro.forEach(function (btn) {
    btn.addEventListener('click', function (ev) {
      ev.stopImmediatePropagation();
      aplicarFiltro(btn.getAttribute('data-filter') || 'Todos');
    }, true);
  });

  /* ---------- 3. PhotoSwipe 5 (Zoom, Contador, Legenda e Miniaturas) ---------- */
  function abrirPhotoSwipe(galeriaEl, itemClicado) {
    if (typeof window.PhotoSwipeLightbox !== 'function' || typeof window.PhotoSwipe !== 'function') return;

    var itensVisiveis = Array.prototype.slice.call(
      galeriaEl.querySelectorAll('.df-gallery-item:not(.df-gal-hidden)')
    );
    if (!itensVisiveis.length) return;

    var dataSource = itensVisiveis.map(function (el) {
      var im = el.querySelector('img');
      var capEl = el.querySelector('.df-gallery-caption');
      return {
        src: el.getAttribute('href'),
        msrc: im ? im.getAttribute('src') : el.getAttribute('href'),
        width: parseInt(el.getAttribute('data-pswp-width'), 10) || 1280,
        height: parseInt(el.getAttribute('data-pswp-height'), 10) || 1024,
        alt: im ? (im.getAttribute('alt') || '') : '',
        caption: capEl ? capEl.textContent.trim() : (im ? (im.getAttribute('alt') || '') : '')
      };
    });

    var startIndex = itensVisiveis.indexOf(itemClicado);
    if (startIndex < 0) startIndex = 0;

    var lightbox = new window.PhotoSwipeLightbox({
      dataSource: dataSource,
      pswpModule: window.PhotoSwipe,
      mainClass: 'df-pswp',
      bgOpacity: 0.96,
      wheelToZoom: true,
      pinchToClose: true,
      doubleTapAction: 'zoom',
      paddingFn: function (viewportSize) {
        return {
          top: 48,
          bottom: viewportSize.x < 640 ? 118 : 132,
          left: viewportSize.x < 640 ? 12 : 40,
          right: viewportSize.x < 640 ? 12 : 40
        };
      },
      showHideAnimationType: reduzMovimento ? 'none' : 'fade',
      zoomAnimationDuration: reduzMovimento ? 0 : 280
    });

    lightbox.on('uiRegister', function () {
      var pswp = lightbox.pswp;

      // Legenda na parte inferior
      pswp.ui.registerElement({
        name: 'custom-caption',
        order: 9,
        isButton: false,
        appendTo: 'root',
        html: '',
        onInit: function (el) {
          el.className = 'pswp__custom-caption';
          pswp.on('change', function () {
            var curr = pswp.currSlide && pswp.currSlide.data;
            el.textContent = (curr && (curr.caption || curr.alt)) || '';
            el.style.display = el.textContent ? '' : 'none';
          });
        }
      });

      // Miniaturas clicáveis na parte inferior
      pswp.ui.registerElement({
        name: 'thumbs',
        order: 10,
        isButton: false,
        appendTo: 'root',
        html: '<div class="pswp__thumbs-inner"></div>',
        onInit: function (el) {
          el.className = 'pswp__thumbs';
          var inner = el.querySelector('.pswp__thumbs-inner');
          var botoes = dataSource.map(function (item, idx) {
            var b = document.createElement('button');
            b.type = 'button';
            b.className = 'pswp__thumb-btn';
            b.setAttribute('aria-label', 'Ver foto ' + (idx + 1) + ' de ' + dataSource.length);
            var th = document.createElement('img');
            th.src = item.msrc;
            th.alt = '';
            th.loading = 'lazy';
            b.appendChild(th);
            b.addEventListener('click', function (ev) {
              ev.stopPropagation();
              pswp.goTo(idx);
            });
            inner.appendChild(b);
            return b;
          });

          pswp.on('change', function () {
            var ativoIdx = pswp.currIndex;
            botoes.forEach(function (b, idx) {
              b.classList.toggle('is-active', idx === ativoIdx);
            });
            var ativoBtn = botoes[ativoIdx];
            if (ativoBtn && ativoBtn.scrollIntoView) {
              ativoBtn.scrollIntoView({ behavior: reduzMovimento ? 'auto' : 'smooth', inline: 'center', block: 'nearest' });
            }
          });
        }
      });
    });

    lightbox.on('destroy', function () {
      if (itemClicado && itemClicado.focus) itemClicado.focus();
    });

    lightbox.init();
    lightbox.loadAndOpen(startIndex);
  }

  galerias.forEach(function (gal) {
    gal.addEventListener('click', function (ev) {
      var item = ev.target instanceof Element && ev.target.closest('.df-gallery-item');
      if (!item) return;
      ev.preventDefault();
      ev.stopImmediatePropagation();
      abrirPhotoSwipe(gal, item);
    }, true);
  });
})();
