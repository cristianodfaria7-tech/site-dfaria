# Medição do site — o que o Cristiano precisa fazer (passo a passo curto)

O site já está pronto. Falta só ligar as contas do Google. Tudo que depende de ID fica
em UM lugar: o começo do arquivo `assets/paginas-estaticas-sNN.js` (bloco `DFARIA_CFG`).
Quem for preencher: troque o '' (vazio) pelo ID, mude o nome do arquivo para o próximo sNN
(trocando nas páginas) e publique. Enquanto estiver vazio, fica desligado e não dá erro.

## 1. Marcar os eventos como conversão no GA4 (5 min) — FAZER PRIMEIRO
1. Entre em analytics.google.com (propriedade do site, ID G-682595J4L0).
2. Administrador (engrenagem, canto de baixo) > Exibição de dados > Eventos.
3. Na lista, ative a estrela/chave "Marcar como evento principal" em:
   `envio_orcamento`, `clique_whatsapp`, `clique_telefone`.
   (Se ainda não aparecerem, espere 24 h depois de o site receber visitas.)
4. Administrador > Exibição de dados > Eventos principais > em `clique_whatsapp` e `clique_telefone`
   escolha "Contagem: uma vez por sessão". Em `envio_orcamento`: "uma vez por evento".

## 2. Ligar o GA4 ao Google Ads (3 min)
1. No GA4: Administrador > Vinculações de produtos > Vinculações do Google Ads > Vincular.
2. Escolha a conta 920-057-4150 > Avançar > deixe "Ativar publicidade personalizada" ligado > Enviar.

## 3. Importar as conversões no Google Ads (5 min)
1. ads.google.com > Metas > Conversões > Resumo > "+ Nova ação de conversão" > Importar >
   Propriedades do Google Analytics 4 > Web > marque `envio_orcamento`, `clique_whatsapp`, `clique_telefone` > Importar.
2. Abra cada uma e defina:
   - `envio_orcamento` = **Ação principal** (é o pedido com dados completos). Contagem: "Uma".
   - `clique_telefone` = **Ação principal**. Contagem: "Uma".
   - `clique_whatsapp` = **Ação secundária** (todo WhatsApp passa antes pelo formulário, então
     o pedido já foi contado em `envio_orcamento`; deixar principal contaria 2 vezes o mesmo cliente).
3. Configurações da conta > Rastreamento: auto-tagging LIGADO + sufixo do URL final
   (ver docs/mapa-anuncio-pagina.md).

## 4 e 5. Google Tag Manager GTM-5J2QDKBQ + Google Ads AW-18071475701 (instalado em 16/12)
O contêiner está no `<head>` de todas as páginas e só carrega depois que o visitante clica em "Aceitar".
O Google Ads AW-18071475701 é destino dentro do GTM (não há segunda tag do Ads no site).
O site manda para o dataLayer só `{event, tipo_acao, pagina}` com estes eventos:
`clique_whatsapp` (1 por sessão), `clique_telefone` (1 por sessão), `envio_orcamento` (1 por pedido, só com sucesso).
Para virarem conversão no Ads, no GTM: crie 3 acionadores "Evento personalizado" com esses nomes e
3 tags "Conversão do Google Ads" (ID 18071475701 + rótulo de cada ação) > Enviar/Publicar.
Não crie no GTM outra tag do GA4 (o site já envia para o G-682595J4L0).

## 6. Search Console: enviar o sitemap (2 min)
search.google.com/search-console > propriedade dfariagastronomia.com.br > Sitemaps >
digite `sitemap.xml` > Enviar.

## 7. Conversão offline (fechou ou não)
Cada pedido tem um número (ex.: DF-261216-AB12) que aparece no e-mail e no WhatsApp do cliente.
Use a planilha (modelo: docs/planilha-pedidos-modelo.csv; o servidor também grava
`pedidos-site.csv` na pasta config da HostGator, depois que o PHP novo for enviado) e marque
"virou_orcamento" e "fechou". Com o gclid da linha dá para importar no Google Ads
(Metas > Conversões > Uploads) os pedidos que fecharam.
