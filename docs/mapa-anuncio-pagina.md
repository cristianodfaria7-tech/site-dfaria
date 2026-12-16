# Mapa fixo: anúncio do Google Ads -> página de destino

Regra: **nenhum anúncio aponta para a home**. Cada grupo de anúncios usa a página que responde à busca.
Sempre com o modelo de rastreamento abaixo (o site guarda gclid/utm e manda junto no pedido).

| Intenção da busca (grupo de anúncios) | Exemplos de palavras-chave | URL final |
|---|---|---|
| Eventos corporativos / confraternização de empresa | buffet para empresa, confraternização de empresa, festa de fim de ano empresa, coffee break | https://dfariagastronomia.com.br/eventos-corporativos |
| Churrasco para empresa | churrasco para empresa, churrasco confraternização, churrasco corporativo | https://dfariagastronomia.com.br/churrasco-para-empresas |
| Casamento | buffet para casamento, buffet casamento cesário lange, buffet casamento tatuí | https://dfariagastronomia.com.br/eventos/casamentos |
| Buffet + Cesário Lange | buffet cesário lange | https://dfariagastronomia.com.br/buffet-em-ces%C3%A1rio-lange |
| Buffet + Tatuí | buffet tatuí, buffet em tatuí | https://dfariagastronomia.com.br/buffet-em-tatu%C3%AD |
| Buffet + Porangaba | buffet porangaba | https://dfariagastronomia.com.br/buffet-em-porangaba |
| Buffet + Conchas | buffet conchas | https://dfariagastronomia.com.br/buffet-em-conchas |
| Buffet + Cerquilho | buffet cerquilho | https://dfariagastronomia.com.br/buffet-em-cerquilho |
| Buffet + Pereiras | buffet pereiras | https://dfariagastronomia.com.br/buffet-em-pereiras |
| Buffet + Tietê | buffet tietê | https://dfariagastronomia.com.br/buffet-em-tiete |
| Formatura | buffet formatura | https://dfariagastronomia.com.br/eventos/formaturas |
| Aniversário / bodas | buffet aniversário, buffet bodas | https://dfariagastronomia.com.br/eventos/aniversarios-bodas-e-celebracoes |

Atenção: as páginas de cidade ainda têm pouco conteúdo próprio (ver relatório de 16/12). Antes de colocar
muito dinheiro em "buffet + cidade", completar os dados reais de cada cidade (PENDENTE com o Cristiano).

## Modelo de rastreamento (Google Ads > Configurações da conta > Rastreamento)

Deixar a **codificação automática (auto-tagging) LIGADA** (é ela que cria o gclid). E colocar no
"Sufixo do URL final" da conta:

```
utm_source=google&utm_medium=cpc&utm_campaign={campaignid}&utm_term={keyword}&utm_content={creative}
```

(`{campaignid}` é o número da campanha no Google Ads.) Com isso, o e-mail de cada pedido mostra a palavra-chave que trouxe o cliente.

## Teste de um anúncio (antes de liberar verba)

Abrir no celular, por exemplo:
`https://dfariagastronomia.com.br/eventos-corporativos?gclid=TESTE&utm_source=google&utm_medium=cpc&utm_campaign=teste&utm_term=buffet`
e pedir um orçamento com o nome "TESTE - ignorar". O e-mail que chega deve mostrar
"Canal: Google Ads", a campanha "teste" e a palavra-chave "buffet".
