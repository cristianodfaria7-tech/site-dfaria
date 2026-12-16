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

## 4. (Opcional, melhora a precisão) Tag do Google Ads direto no site
1. Google Ads > Metas > Conversões > crie a ação "Site - pedido de orçamento" (Site, manual) >
   "Usar o Google tag" > copie o ID `AW-…` e o rótulo (label) que aparece em `send_to: 'AW-…/rótulo'`.
2. Mande o AW-… e os rótulos para quem cuida do site, que preenche ADS, ADS_LABEL_FORMULARIO,
   ADS_LABEL_WHATSAPP e ADS_LABEL_TELEFONE. (Se usar isso, deixe as importadas do GA4 como secundárias.)

## 5. (Opcional) Google Tag Manager
Só se alguém for gerenciar tags por lá: tagmanager.google.com > Criar conta > contêiner "Web" >
copie o ID `GTM-…` e mande para preencher em GTM. Não crie no GTM outra tag do GA4 (o site já envia).
O site manda para o GTM os eventos `dfaria_envio_orcamento`, `dfaria_clique_whatsapp`, `dfaria_clique_telefone`.

## 6. Search Console: enviar o sitemap (2 min)
search.google.com/search-console > propriedade dfariagastronomia.com.br > Sitemaps >
digite `sitemap.xml` > Enviar.

## 7. Conversão offline (fechou ou não)
Cada pedido tem um número (ex.: DF-261216-AB12) que aparece no e-mail e no WhatsApp do cliente.
Use a planilha (modelo: docs/planilha-pedidos-modelo.csv; o servidor também grava
`pedidos-site.csv` na pasta config da HostGator, depois que o PHP novo for enviado) e marque
"virou_orcamento" e "fechou". Com o gclid da linha dá para importar no Google Ads
(Metas > Conversões > Uploads) os pedidos que fecharam.
