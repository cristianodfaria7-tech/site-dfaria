-- ==============================================================================
-- FASE 3: PAINEL DO CHEF - SCHEMA E SEED COMPLETO DAS 19 PÁGINAS DO SITE
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.site_pages (
    id TEXT PRIMARY KEY,
    nome TEXT NOT NULL,
    categoria TEXT NOT NULL,
    slug TEXT NOT NULL,
    meta_title TEXT,
    meta_description TEXT,
    hero JSONB NOT NULL DEFAULT '{}'::jsonb,
    secoes JSONB NOT NULL DEFAULT '[]'::jsonb,
    galeria JSONB NOT NULL DEFAULT '[]'::jsonb,
    dados_extras JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

ALTER TABLE public.site_pages ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Leitura pública site_pages" ON public.site_pages;
CREATE POLICY "Leitura pública site_pages" ON public.site_pages FOR SELECT USING (true);

DROP POLICY IF EXISTS "Controle total autenticado site_pages" ON public.site_pages;
CREATE POLICY "Controle total autenticado site_pages" ON public.site_pages FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- BUCKET DE MÍDIA
INSERT INTO storage.buckets (id, name, public) VALUES ('dfaria-midia', 'dfaria-midia', true) ON CONFLICT (id) DO NOTHING;

-- SEED DAS 19 PÁGINAS
INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'home',
  '🏠 Início (Página Principal)',
  'Institucional',
  '/',
  'Buffet para Casamentos e Eventos Corporativos | D&#x27;Faria',
  'Buffet e gastronomia para casamentos, eventos corporativos, formaturas e celebrações em Cesário Lange e região. Desde 2016, com mais de 38 anos de experiência do chef Cristiano De Faria.',
  '{"titulo":"EU ASSUMO CADA DETALHE.","subtitulo":"VOCÊ VIVE O MELHOR DO SEU EVENTO.","imagem":{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Um pouco do nosso trabalho ao vivo","texto":"Montagem, atendimento e apresentação: o cuidado que aplicamos em cada evento.\n\nSOLICITAR ORÇAMENTO Eventos","imagem":null,"itens":[]},{"id":"sec-2","titulo":"O formato do dia, do jeito que ele pede","texto":"D’FARIA GASTRONOMIA","imagem":null,"itens":["Eventos Corporativos Coffee breaks, jantares, palestras e grandes operações de fim de ano.","Formaturas Celebrações grandes, com operação organizada do início ao fim.","Aniversários, Bodas e Celebrações Datas marcantes com gastronomia e serviço à altura."]},{"id":"sec-3","titulo":"Fogo, técnica e apresentação","texto":"Da brasa viva sob a grelha ao corte preciso diante do convidado, cada estação do D’Faria Gastronomia é montada para servir o momento — conforme a proposta contratada.\n\nSolicite seu orçamento Ver toda a gastronomia Ver cardápios Galeria","imagem":null,"itens":[]},{"id":"sec-4","titulo":"Eventos, pratos, montagem e serviço","texto":"Por que o D’Faria","imagem":null,"itens":[]},{"id":"sec-5","titulo":"Gastronomia é metade. A outra metade é operação.","texto":"Cozinhar bem resolve o cardápio. Servir bem depende de equipe, estrutura, logística e coordenação — e é aí que se decide se o evento corre bem.\n\nHistória","imagem":null,"itens":[]},{"id":"sec-6","titulo":"Desde 2016, com mais de 38 anos de experiência por trás","texto":"O D’Faria nasceu em 2016, mas a experiência que sustenta a casa vem de mais de 38 anos do chef Cristiano De Faria entre gastronomia, gestão, planejamento, coordenação de equipes, atendimento, logística e estrutura — em eventos pequenos e em grandes operações.\n\nNúmeros que sustentam a promessa\n\nTodos os números abaixo se referem à trajetória real do D’Faria e do chef Cristiano De Faria.\n\n38+ anos\n\nde experiência profissional do chef Cristiano De Faria\n\nTrajetória pessoal dedicada a gastronomia, serviço e operação de eventos — o D’Faria existe desde 2016.\n\n320 eventos\n\nrealizados pelo D’Faria desde 2016\n\nCasamentos, festas de família, formaturas e celebrações corporativas.\n\n8.500 convidados\n\nna maior operação já supervisionada\n\nCenter Norte, São Paulo — operação conduzida na trajetória profissional anterior ao D’Faria.\n\nRegiões atendidas","imagem":null,"itens":[]},{"id":"sec-7","titulo":"Cidades, condomínios e espaços da região","texto":"Operação sediada em Cesário Lange, com atendimento nas cidades e nos espaços de eventos do entorno.\n\nDepoimentos","imagem":null,"itens":["01 Cesário Lange →","02 Tatuí →","03 Porangaba →","04 Conchas →","05 Cerquilho →","06 Pereiras →","07 Tietê →","08 Residencial Village Manacá →","09 Ninho Verde I Eco Residence →","10 Condomínio Jatobá →"]},{"id":"sec-8","titulo":"O que nossos clientes dizem","texto":"Nota 5.0 com 61 avaliações no Google. Avaliações reais de clientes, publicadas no perfil oficial do D’Faria.\n\nA confiança se prova na mesa. Veja como o D’Faria é avaliado.\n\nAvaliações reais de clientes, direto no perfil oficial no Google.\n\nCaroline Câncio de Oliveira · 2 semanas atrás\n\nLarissa Ferreira · um mês atrás\n\nEmilyn Monreal · um mês atrás\n\nElias Miguel Inácio Silvestre · 2 meses atrás\n\nMarili Aparecida · 2 meses atrás\n\nAvaliações publicadas no Perfil da Empresa no Google.\n\nPerguntas frequentes","imagem":{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"},"itens":["★★★★★ “Quero agradecer ao buffet por todo o carinho, dedicação e profissionalismo! ❤️ Tudo estava maravilhoso, desde o atendimento até a organização, a comida e cada detalhe. Vocês fizeram parte de um momento muito especial e ajudaram a tornar os 15 anos da minha filha inesquecíveis. Foi tudo feito com muito capricho e amor! Gratidão por fazerem parte desse sonho! 🩵✨” Caroline Câncio de Oliveira · 2 semanas atrás Ver avaliação no Google","★★★★★ “Comida e atendimento SENSACIONAL! Nunca comi comida tão gostosa como comi nesses dias com esse buffet.” Larissa Ferreira · um mês atrás Ver avaliação no Google","★★★★★ “Nossa experiência com o buffet foi excelente! A comida claramente foi preparada com muito capricho, estava saborosa e muito bem temperada. A mesa foi muito bem servida e organizada, com bastante atenção aos detalhes. Além da qualidade da comida, destaco o atendimento. O Cristiano e toda a equipe foram extremamente solícitos, educados e colaborativos durante todo o evento. Mostraram-se flexíveis diante das nossas necessidades específicas, foram cuidadosos com os ajustes de horário e sempre muito responsivos aos feedbacks e às demandas que surgiram. Os profissionais apresentaram-se responsáveis, agradáveis, bem articulados na busca por soluções, transmitindo confiança. Certamente voltaremos a contratá-los em outras oportunidades. Recomendamos muito!” Emilyn Monreal · um mês atrás Ver avaliação no Google","★★★★★ “Quero deixar aqui o meu agradecimento especial ao Buffet D&#x27;Faria e Gastronomia Por todo o excelente serviço prestado. Foi tudo preparado com muito carinho, dedicação e profissionalismo, e isso fez toda a diferença. Agradeço de coração por todo o cuidado e atenção em cada detalhe. Recomendo muito o trabalho de vocês! Muito obrigado por fazerem parte desse momento e contribuírem para que tudo fosse ainda mais especial! 👏🏼❤️🍽️” Elias Miguel Inácio Silvestre · 2 meses atrás Ver avaliação no Google","★★★★★ “Contratar o D’Faria Gastronomia e Eventos foi uma das melhores decisões para o nosso evento. Desde o primeiro contato fomos atendidos com muito profissionalismo e atenção. A qualidade das carnes, especialmente a costela no fogo de chão e a parrilla, impressionou todos os convidados. A equipe foi extremamente educada, organizada e cuidou de cada detalhe com muito capricho. Recebemos muitos elogios pela comida e pelo atendimento. Tudo foi servido no tempo certo, com excelente apresentação e um sabor impecável. Recomendo de olhos fechados para quem procura um buffet de alto padrão e quer proporcionar uma experiência inesquecível aos convidados. Com certeza contrataremos novamente!” Marili Aparecida · 2 meses atrás Ver avaliação no Google"]},{"id":"sec-9","titulo":"O que costumam nos perguntar","texto":"Ficou alguma dúvida? Fale pelo WhatsApp .\n\nCasamentos, eventos corporativos, formaturas, aniversários, festas de 15 anos, bodas, confraternizações e celebrações em geral, em diferentes portes.\n\nSim. O cardápio é montado junto com o cliente e pode contemplar opções vegetarianas e veganas, além de restrições alimentares informadas na fase de proposta.\n\nO valor depende do número de convidados, do cardápio, do formato do serviço, da estrutura necessária e da distância até o local. Por isso a proposta é feita caso a caso, sem tabela fixa.\n\nConforme a proposta contratada, o serviço pode envolver gastronomia, equipe especializada, mobiliário, enxoval, louças, prataria, réchauds, estações gastronômicas e a estrutura necessária para a execução do evento.\n\nQuanto antes, maior a disponibilidade de data — especialmente em alta temporada de casamentos e no fim de ano. Consulte a data desejada pelo WhatsApp para verificar a agenda.\n\nA degustação é combinada durante a negociação da proposta, conforme o tipo de evento e o cardápio em estudo. Fale com a equipe para alinhar as condições.\n\nSim, esses itens podem ser fornecidos conforme a proposta contratada, incluindo mobiliário, enxoval, louças, prataria e peças de serviço.\n\nA equipe é definida pelo número de convidados, pelo formato do serviço e pela estrutura do local, de modo a manter o ritmo de atendimento durante todo o evento.\n\nAjustes de número de convidados devem ser informados dentro do prazo combinado na proposta, para que cardápio, equipe e estrutura sejam redimensionados.\n\nSim. O serviço é executado em chácaras, sítios, condomínios, residências, espaços de eventos e na própria sede das empresas.\n\nSim. Coffee breaks, reuniões, treinamentos, palestras, workshops, confraternizações, festas de fim de ano, comemorações de metas, aniversários empresariais, almoços, jantares, coquetéis e lançamentos.\n\nSim. A experiência profissional de Cristiano D’Faria inclui a supervisão de uma grande operação realizada no Center Norte, em São Paulo, para aproximadamente 8.500 pessoas, com 850 mesas de 10 lugares, 12 pontos de buffet, 6 ilhas de open bar e centenas de profissionais envolvidos. Essa operação pertence à sua trajetória profissional anterior à criação do D’Faria Gastronomia e Eventos.\n\nInforme data, cidade e local, número aproximado de convidados, tipo de evento e serviço de interesse. Com esses dados a proposta sai mais próxima da realidade do seu evento.\n\nCesário Lange, Tatuí, Boituva, Cerquilho, Tietê, Itapetininga, Conchas, Pereiras e Porangaba, além de condomínios e espaços de eventos da região.\n\nDepois do primeiro contato, são levantadas as informações do evento, montada a proposta com cardápio, equipe e estrutura e, com o aceite, a data é reservada na agenda.","imagem":null,"itens":[]},{"id":"sec-10","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-11","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-12","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-13","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-14","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-15","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"},{"src":"/reviews/larissa-ferreira.png","alt":"Foto de perfil de Larissa Ferreira no Google"},{"src":"/reviews/emilyn-monreal.png","alt":"Foto de perfil de Emilyn Monreal no Google"},{"src":"/reviews/elias-miguel-inacio-silvestre.png","alt":"Foto de perfil de Elias Miguel Inácio Silvestre no Google"},{"src":"/reviews/marili-aparecida.png","alt":"Foto de perfil de Marili Aparecida no Google"}]'::jsonb,
  '{"faq":[{"pergunta":"Quais tipos de eventos o D''Faria atende?","resposta":"Casamentos, eventos corporativos, formaturas, aniversários, festas de 15 anos, bodas, confraternizações e celebrações em geral, em diferentes portes."},{"pergunta":"Existem opções vegetarianas e veganas?","resposta":"Sim. O cardápio é montado junto com o cliente e pode contemplar opções vegetarianas e veganas, além de restrições alimentares informadas na fase de proposta."},{"pergunta":"Quanto custa contratar um buffet?","resposta":"O valor depende do número de convidados, do cardápio, do formato do serviço, da estrutura necessária e da distância até o local. Por isso a proposta é feita caso a caso, sem tabela fixa."},{"pergunta":"O que está incluído no buffet?","resposta":"Conforme a proposta contratada, o serviço pode envolver gastronomia, equipe especializada, mobiliário, enxoval, louças, prataria, réchauds, estações gastronômicas e a estrutura necessária para a execução do evento."},{"pergunta":"Com quanto tempo de antecedência devo contratar?","resposta":"Quanto antes, maior a disponibilidade de data — especialmente em alta temporada de casamentos e no fim de ano. Consulte a data desejada pelo WhatsApp para verificar a agenda."},{"pergunta":"Como funciona a degustação?","resposta":"A degustação é combinada durante a negociação da proposta, conforme o tipo de evento e o cardápio em estudo. Fale com a equipe para alinhar as condições."},{"pergunta":"O buffet fornece mesas, louças e réchauds?","resposta":"Sim, esses itens podem ser fornecidos conforme a proposta contratada, incluindo mobiliário, enxoval, louças, prataria e peças de serviço."},{"pergunta":"Como é dimensionada a equipe?","resposta":"A equipe é definida pelo número de convidados, pelo formato do serviço e pela estrutura do local, de modo a manter o ritmo de atendimento durante todo o evento."},{"pergunta":"O que acontece se o número de convidados mudar?","resposta":"Ajustes de número de convidados devem ser informados dentro do prazo combinado na proposta, para que cardápio, equipe e estrutura sejam redimensionados."},{"pergunta":"O D''Faria atende chácaras, sítios, condomínios, residências e empresas?","resposta":"Sim. O serviço é executado em chácaras, sítios, condomínios, residências, espaços de eventos e na própria sede das empresas."},{"pergunta":"O D''Faria atende eventos corporativos?","resposta":"Sim. Coffee breaks, reuniões, treinamentos, palestras, workshops, confraternizações, festas de fim de ano, comemorações de metas, aniversários empresariais, almoços, jantares, coquetéis e lançamentos."},{"pergunta":"O D''Faria atende eventos de grande porte?","resposta":"Sim. A experiência profissional de Cristiano D’Faria inclui a supervisão de uma grande operação realizada no Center Norte, em São Paulo, para aproximadamente 8.500 pessoas, com 850 mesas de 10 lugares, 12 pontos de buffet, 6 ilhas de open bar e centenas de profissionais envolvidos. Essa operação pertence à sua trajetória profissional anterior à criação do D’Faria Gastronomia e Eventos."},{"pergunta":"Como solicitar um orçamento preciso?","resposta":"Informe data, cidade e local, número aproximado de convidados, tipo de evento e serviço de interesse. Com esses dados a proposta sai mais próxima da realidade do seu evento."},{"pergunta":"O D''Faria atende quais cidades e regiões?","resposta":"Cesário Lange, Tatuí, Boituva, Cerquilho, Tietê, Itapetininga, Conchas, Pereiras e Porangaba, além de condomínios e espaços de eventos da região."},{"pergunta":"Como funciona a contratação e definição da proposta?","resposta":"Depois do primeiro contato, são levantadas as informações do evento, montada a proposta com cardápio, equipe e estrutura e, com o aceite, a data é reservada na agenda."}]}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'o-dfaria',
  '👨‍🍳 O D’Faria & Chef Cristiano',
  'Institucional',
  '/o-dfaria',
  'O D&#x27;Faria — história, experiência, equipe e estrutura',
  'Chef Cristiano De Faria, 38 anos de experiência. D’Faria Gastronomia e Eventos, desde 2016, com 320 eventos realizados em Cesário Lange e região.',
  '{"titulo":"O D’Faria","subtitulo":"Buffet para casamentos e eventos em Cesário Lange e região","imagem":{"src":"/__l5e/assets-v1/e5d011ca-5a5d-4743-8fa0-987e11261d08/salao-mesas-redondas-recepcao-dfaria.webp","alt":"Salão montado com mesas redondas para recepção do D’Faria"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Conheça o D’Faria em vídeo","texto":"Nossa história","imagem":{"src":"/__l5e/assets-v1/e5d011ca-5a5d-4743-8fa0-987e11261d08/salao-mesas-redondas-recepcao-dfaria.webp","alt":"Salão montado com mesas redondas para recepção do D’Faria"},"itens":[]},{"id":"sec-2","titulo":"Uma história construída em torno de grandes momentos.","texto":"Experiência, gastronomia e excelência operacional transformando celebrações em experiências memoráveis.\n\nHistória","imagem":{"src":"/__l5e/assets-v1/79439b84-da56-495f-9a75-81311d234e2c/mesa-posta-beira-piscina-dfaria.webp","alt":"Mesa posta à beira da piscina para evento ao ar livre"},"itens":[]},{"id":"sec-3","titulo":"Nasceu da cozinha. Cresceu com os eventos.","texto":"O D’Faria nasceu da cozinha e cresceu com os eventos. Ao longo de mais de 38 anos, a operação foi se ampliando: mais formatos, mais convidados, mais estrutura própria e uma equipe treinada para trabalhar sob pressão de horário.\n\nDesde 2016, o D’Faria Gastronomia e Eventos realizou 320 eventos, entre casamentos, celebrações familiares, formaturas e eventos de empresas.\n\nExperiência e trajetória","imagem":null,"itens":[]},{"id":"sec-4","titulo":"Gastronomia, gestão e operação no mesmo comando.","texto":"A experiência do D’Faria envolve gastronomia, gestão, operação de eventos, planejamento, coordenação de equipes, atendimento, logística e estrutura.\n\nAntes de construir o D’Faria, Cristiano D’Faria acumulou experiência em grandes operações de gastronomia e eventos, atuando como maître principal do Buffet Maria Fulô, em São Paulo. Na prática, sua atuação envolvia liderança, coordenação e supervisão operacional de grandes equipes e estruturas.\n\n38+ anos de experiência\n\n320 eventos realizados pelo D’Faria desde 2016\n\n8.500 convidados na maior operação (trajetória anterior do chef)\n\nEquipe","imagem":{"src":"/__l5e/assets-v1/f4ef0018-2e70-437f-9026-c2f8a2094d3a/estacao-saladas-arroz-rechauds-dfaria.webp","alt":"Estação de saladas, arroz e acompanhamentos em réchauds de inox"},"itens":[]},{"id":"sec-5","titulo":"Cozinha, salão e coordenação com funções definidas.","texto":"A equipe é dimensionada evento a evento, considerando número de convidados, formato do serviço e características do local. Cozinha, salão e coordenação trabalham com funções definidas desde a montagem.\n\nEstrutura","imagem":null,"itens":[]},{"id":"sec-6","titulo":"Tudo o que o evento precisa para acontecer.","texto":"Conforme a proposta contratada, o D’Faria pode fornecer gastronomia, equipe especializada, mobiliário, enxoval, louças, prataria, réchauds, estações gastronômicas e a estrutura necessária para a execução do evento.\n\nTrajetória profissional\n\n8.500\n\npessoas, aproximadamente","imagem":{"src":"/__l5e/assets-v1/455b55ff-e44a-494e-8d42-9ec932b0f072/mesas-montadas-evento-ar-livre-dfaria.webp","alt":"Mesas montadas com toalhas e cadeiras em evento ao ar livre estruturado pelo D’Faria"},"itens":[]},{"id":"sec-7","titulo":"Center Norte, São Paulo — operação para cerca de 8.500 pessoas","texto":"Entre as grandes operações sob sua supervisão nesse período está um evento realizado no Center Norte, em São Paulo, para aproximadamente 8.500 pessoas.\n\nOperação realizada durante a atuação de Cristiano D’Faria como maître principal do Buffet Maria Fulô, em São Paulo — parte da sua trajetória profissional anterior à criação do D’Faria Gastronomia e Eventos.","imagem":null,"itens":[]},{"id":"sec-8","titulo":"A confiança se prova na mesa. Veja como o D’Faria é avaliado.","texto":"Avaliações reais de clientes, direto no perfil oficial no Google.","imagem":null,"itens":[]},{"id":"sec-9","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-10","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-11","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-12","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-13","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-14","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[{"src":"/__l5e/assets-v1/e5d011ca-5a5d-4743-8fa0-987e11261d08/salao-mesas-redondas-recepcao-dfaria.webp","alt":"Salão montado com mesas redondas para recepção do D’Faria"},{"src":"/__l5e/assets-v1/79439b84-da56-495f-9a75-81311d234e2c/mesa-posta-beira-piscina-dfaria.webp","alt":"Mesa posta à beira da piscina para evento ao ar livre"},{"src":"/__l5e/assets-v1/f4ef0018-2e70-437f-9026-c2f8a2094d3a/estacao-saladas-arroz-rechauds-dfaria.webp","alt":"Estação de saladas, arroz e acompanhamentos em réchauds de inox"},{"src":"/__l5e/assets-v1/3836589a-379b-4536-b7ee-54a3974d88a3/equipe-servindo-sobremesas-bandeja-dfaria.webp","alt":"Profissional da equipe do D’Faria servindo sobremesas em bandeja durante o evento"},{"src":"/__l5e/assets-v1/455b55ff-e44a-494e-8d42-9ec932b0f072/mesas-montadas-evento-ar-livre-dfaria.webp","alt":"Mesas montadas com toalhas e cadeiras em evento ao ar livre estruturado pelo D’Faria"},{"src":"/__l5e/assets-v1/67ace9da-8071-4626-812a-f63776a428b3/buffet-rechauds-saladas-dfaria.webp","alt":"Buffet montado com réchauds, saladas e acompanhamentos em evento do D’Faria"},{"src":"/__l5e/assets-v1/4233a8bd-f9f5-4419-ac63-391420711ec7/estacao-churrasco-brasa-dfaria.webp","alt":"Estação de churrasco com brasa e cortes em preparo"},{"src":"/__l5e/assets-v1/459e8554-24ce-4397-b95e-e3c6e7fa59fc/ilha-de-frios-evento-noturno-dfaria.webp","alt":"Ilha de frios montada pela equipe do D’Faria em evento noturno"}]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'eventos',
  '🎉 Eventos (Visão Geral)',
  'Eventos',
  '/eventos',
  'Eventos atendidos | D&#x27;Faria Gastronomia e Eventos',
  'Casamentos, eventos corporativos, formaturas, aniversários, bodas e celebrações com gastronomia, equipe e estrutura do D&#x27;Faria.',
  '{"titulo":"Eventos atendidos pelo D’Faria","subtitulo":"Cada formato tem um ritmo próprio de serviço. Escolha o tipo de evento para ver como o D’Faria trabalha.","imagem":{"src":"/og-dfaria.jpg","alt":"Eventos atendidos pelo D’Faria"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-2","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-3","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-4","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-5","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-6","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'casamentos',
  '💍 Casamentos',
  'Eventos',
  '/eventos/casamentos',
  'Buffet para Casamentos | D&#x27;Faria Gastronomia e Eventos',
  'Buffet para casamentos em Cesário Lange e região, com gastronomia, equipe, estrutura e atendimento personalizado. Mais de 38 anos de experiência.',
  '{"titulo":"Buffet para Casamentos","subtitulo":"O casamento é um dia de muitas decisões e de uma única memória. O D&#x27;Faria acompanha o casal do planejamento do cardápio à última mesa recolhida, com gastronomia, equipe e estrutura dimensionadas para o formato da celebração.","imagem":{"src":"/og-dfaria.jpg","alt":"Buffet para Casamentos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"O que compõe o serviço","texto":"Cada casamento recebe uma proposta própria. Conforme a proposta contratada, o serviço pode envolver:","imagem":null,"itens":["Gastronomia e cardápio personalizado","Equipe especializada de cozinha e salão","Mobiliário, enxoval, louças e prataria","Réchauds e peças de serviço","Estações gastronômicas ao vivo","Estrutura necessária para a execução do evento"]},{"id":"sec-2","titulo":"Formatos atendidos","texto":"Recepções em chácaras, sítios, condomínios, espaços de eventos e residências, do jantar servido à mesa ao buffet completo com ilhas e estações.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Como começamos","texto":"A conversa inicial define número de convidados, data, local e estilo da recepção. A partir disso montamos a proposta com cardápio, equipe e estrutura.","imagem":null,"itens":[]},{"id":"sec-4","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Eventos Corporativos","Formaturas"]},{"id":"sec-5","titulo":"Onde atendemos","texto":"O D’Faria leva estrutura, equipe e gastronomia completa para as cidades e locais da região:","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-6","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-7","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-8","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-9","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-10","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-11","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'corporativos',
  '🏢 Eventos Corporativos',
  'Eventos',
  '/eventos-corporativos',
  'Eventos Corporativos e Confraternização de Empresa | D&#x27;Faria',
  'Buffet para eventos corporativos: churrasco para empresas, confraternização de fim de ano, coffee breaks, almoços, jantares e coquetéis em Cesário Lange, Tatuí, Cerquilho, Tietê e região.',
  '{"titulo":"Buffet para Eventos Corporativos","subtitulo":"Gastronomia + Estrutura + Serviço","imagem":{"src":"/og-dfaria.jpg","alt":"Buffet para Eventos Corporativos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Recepções que abrem o apetite","texto":"Entradas e petiscos servidos em eventos do D’Faria — montados no local, conforme a proposta contratada.\n\nClientes já atendidos","imagem":null,"itens":["Pastel com caldo de cana","Flor de batatas chips","Terrine na tela, com cestos de pães, crostines, crostatas e grisines","Mini batatas em conserva de chimichurri"]},{"id":"sec-2","titulo":"Nosso portfólio.","texto":"Algumas das empresas e instituições que fazem parte do nosso portfólio.\n\nOperações realizadas para empresas, cooperativas e instituições.\n\nD’Faria Gastronomia e Eventos\n\nFormatos atendidos","imagem":null,"itens":["Bayer","Bradesco","Bunge Alimentos","Canopus","Fadel Soluções em Logística","Nitro","Sicoob","Sicredi","LAF Sorocaba","Igreja Presbiteriana do Morumbi"]},{"id":"sec-3","titulo":"Do coffee break da manhã à festa de fim de ano","texto":"O D&#x27;Faria atende empresas em diferentes formatos:\n\nRotina corporativa","imagem":null,"itens":["01 Churrasco corporativo e confraternização de equipe","02 Festas de fim de ano","03 Coffee breaks","04 Reuniões, treinamentos e palestras","05 Workshops","06 Comemorações de metas e aniversários empresariais","07 Almoços, jantares e coquetéis","08 Lançamentos","09 Grandes operações"]},{"id":"sec-4","titulo":"Coffee breaks, almoços, jantares e coquetéis","texto":"Para a rotina corporativa, o serviço se ajusta ao relógio do evento: coffee break entre blocos de treinamento, almoço servido dentro da janela de intervalo, jantar de encerramento ou coquetel de lançamento e networking.","imagem":null,"itens":["Coffee break de manhã, tarde ou entre sessões","Almoço executivo servido no local","Jantar de encerramento ou premiação","Coquetel de lançamento e networking","Ilhas de frios e finger foods para recepção"]},{"id":"sec-5","titulo":"Churrasco para empresas e confraternizações","texto":"O churrasco é o formato mais pedido para confraternizar equipe: reúne todo mundo em volta da brasa e funciona tanto no pátio da empresa quanto em chácaras e espaços alugados. O D&#x27;Faria leva assadores, cortes, acompanhamentos, equipe de cozinha e de salão — a estação pode ser churrasco premium, parrilla argentina ou costela de chão, conforme a proposta contratada.\n\nNovembro e dezembro concentram a agenda corporativa e as datas se esgotam primeiro. Fechar cardápio, número de convidados e local com antecedência é o que garante a data e permite dimensionar equipe e estrutura com folga.\n\nExperiência gastronômica","imagem":null,"itens":[]},{"id":"sec-6","titulo":"Evento de empresa também se lembra pela mesa","texto":"As estações do D’Faria Gastronomia entram no evento corporativo conforme a proposta contratada — da brasa à recepção com ilhas de frios e finger foods.\n\nSolicite seu orçamento Ver toda a gastronomia Estrutura e serviço","imagem":null,"itens":[]},{"id":"sec-7","titulo":"Não é só a comida. É a operação inteira.","texto":"O serviço pode ser executado na sede da empresa, em espaços de eventos, auditórios, chácaras e locais externos, conforme a proposta contratada. Quando o espaço não tem cozinha de apoio, a estrutura vai junto.\n\nChef Cristiano de Faria","imagem":null,"itens":[]},{"id":"sec-8","titulo":"Experiência à frente. Precisão em cada detalhe.","texto":"Um evento corporativo representa a sua empresa. A gastronomia, a apresentação e o ritmo do serviço precisam estar à altura dessa responsabilidade.\n\nÀ frente do D’Faria desde 2016, o chef Cristiano de Faria reúne mais de 38 anos de experiência profissional em gastronomia e eventos. Essa trajetória orienta o planejamento do cardápio, a montagem das estações e o dimensionamento da equipe para cada ocasião.\n\nDo coffee break ao jantar de encerramento, a proposta considera o perfil dos participantes, os horários e a estrutura do local — para receber sua equipe, seus clientes e seus parceiros com cuidado e profissionalismo.\n\nCapacidade operacional","imagem":null,"itens":[]},{"id":"sec-9","titulo":"Experiência para dimensionar qualquer porte","texto":"A trajetória profissional de Cristiano D’Faria inclui a supervisão de uma operação para cerca de 8.500 pessoas no Center Norte, em São Paulo, anterior à criação do D’Faria. Estrutura, equipe e logística são dimensionadas para o porte de cada evento.","imagem":null,"itens":[]},{"id":"sec-10","titulo":"A confiança se prova na mesa. Veja como o D’Faria é avaliado.","texto":"Avaliações reais de clientes, direto no perfil oficial no Google.\n\nComo pedir a proposta","imagem":null,"itens":[]},{"id":"sec-11","titulo":"Quatro informações e a proposta já sai dimensionada","texto":"Informe data, cidade e local, número aproximado de participantes, horário e formato desejado (churrasco, coffee break, almoço, jantar ou coquetel). Com esses dados a proposta sai com cardápio, equipe e estrutura já dimensionados. Empresas com nota fiscal e prazos internos de aprovação devem sinalizar isso logo no primeiro contato.\n\nSolicite seu orçamento Fale pelo WhatsApp Prefere escrever com calma? Envie pelo formulário de orçamento ou ligue para (15) 99683-4734 .","imagem":null,"itens":[]},{"id":"sec-12","titulo":"Onde atendemos","texto":"O D’Faria leva estrutura, equipe e gastronomia completa para as cidades e locais da região:","imagem":null,"itens":["Cesário Lange →","Tatuí →","Porangaba →","Conchas →","Cerquilho →","Pereiras →","Tietê →","Residencial Village Manacá →","Ninho Verde I Eco Residence →","Colina das Estrelas →"]},{"id":"sec-13","titulo":"Vamos montar o evento da sua empresa?","texto":"Informe data, cidade, número de participantes e formato. A partir daí montamos a proposta com cardápio, equipe e estrutura.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-14","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-15","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'formaturas',
  '🎓 Formaturas',
  'Eventos',
  '/eventos/formaturas',
  'Buffet para Formaturas | D&#x27;Faria Gastronomia e Eventos',
  'Buffet para formaturas com gastronomia, equipe e estrutura para grandes públicos, em Cesário Lange, Tatuí, Cerquilho, Tietê e região.',
  '{"titulo":"Buffet para Formaturas","subtitulo":"Formatura reúne muita gente em pouco tempo. O planejamento de fluxo, equipe e reposição é o que garante que todo mundo seja bem servido — do primeiro ao último convidado.","imagem":{"src":"/og-dfaria.jpg","alt":"Buffet para Formaturas"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Estrutura para grandes públicos","texto":"Dimensionamento de equipe, estações gastronômicas e reposição contínua, conforme o número de convidados e o formato do salão.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Opções gastronômicas","texto":"Churrasco premium, parrilla argentina, costela de chão, ilhas de frios e finger foods e estações gastronômicas podem compor o cardápio, conforme a proposta contratada.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Onde atendemos","texto":"O D’Faria leva estrutura, equipe e gastronomia completa para as cidades e locais da região:","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-5","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-6","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-7","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-8","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-9","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-10","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'aniversarios',
  '🎂 Aniversários e Bodas',
  'Eventos',
  '/eventos/aniversarios-bodas-e-celebracoes',
  'Buffet para Aniversários, Bodas e Celebrações | D&#x27;Faria',
  'Buffet para aniversários, festas de 15 anos, bodas e celebrações familiares, com gastronomia, equipe e estrutura em Cesário Lange e região.',
  '{"titulo":"Buffet para Aniversários, Bodas e Celebrações","subtitulo":"Aniversários, festas de 15 anos, bodas e comemorações em família pedem proximidade. O D&#x27;Faria ajusta cardápio, serviço e montagem ao tamanho e ao clima da celebração.","imagem":{"src":"/og-dfaria.jpg","alt":"Buffet para Aniversários, Bodas e Celebrações"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Celebrações atendidas","texto":"Entre os formatos mais comuns:","imagem":null,"itens":["Aniversários","Festas de 15 anos","Bodas","Almoços e jantares em família","Confraternizações"]},{"id":"sec-2","titulo":"Em casa, na chácara ou no salão","texto":"O D&#x27;Faria atende chácaras, sítios, condomínios, residências e espaços de eventos, levando gastronomia, equipe e estrutura conforme a proposta contratada.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Onde atendemos","texto":"O D’Faria leva estrutura, equipe e gastronomia completa para as cidades e locais da região:","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-5","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-6","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-7","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-8","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-9","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-10","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'gastronomia',
  '🍲 Gastronomia (Visão Geral)',
  'Gastronomia',
  '/gastronomia',
  'Gastronomia para eventos | D&#x27;Faria Gastronomia e Eventos',
  'Churrasco premium, parrilla argentina, costela de chão, ilhas de frios e finger foods, esculturas em frutas e estações gastronômicas.',
  '{"titulo":"Fogo, técnica e apresentação","subtitulo":"As experiências gastronômicas do D’Faria são montadas no local do evento, conforme a proposta contratada.","imagem":{"src":"/og-dfaria.jpg","alt":"Fogo, técnica e apresentação"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Churrasco Premium","texto":"Cortes nobres, ponto controlado e serviço contínuo. O churrasco premium do D&#x27;Faria é preparado no local do evento e servido no ritmo da festa.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Parrilla Argentina","texto":"A parrilla é gastronomia e cena ao mesmo tempo: o fogo fica à vista, o corte acontece na frente do convidado e o serviço segue quente do início ao fim.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Costela de Chão","texto":"Fogo baixo, tempo longo e paciência. A costela de chão é uma estação de presença: ela marca o ambiente antes mesmo de ser servida.","imagem":null,"itens":[]},{"id":"sec-4","titulo":"Ilhas de Frios e Finger Foods","texto":"As ilhas de frios e finger foods abrem o evento. É o primeiro contato do convidado com a mesa — e por isso recebem cuidado de montagem, apresentação e reposição.","imagem":null,"itens":[]},{"id":"sec-5","titulo":"Esculturas em Frutas","texto":"Trabalho manual que dá volume, cor e centro às ilhas. As esculturas em frutas compõem a apresentação das mesas e estações.","imagem":null,"itens":[]},{"id":"sec-6","titulo":"Estações Gastronômicas","texto":"Estações distribuem o fluxo de convidados e transformam o serviço em experiência. Cada uma é montada com equipe, equipamento e peças próprias.","imagem":null,"itens":[]},{"id":"sec-7","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-8","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-9","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-10","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-11","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-12","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'churrasco-premium',
  '🥩 Churrasco Premium',
  'Gastronomia',
  '/gastronomia/churrasco-premium',
  'Churrasco Premium para Eventos | D&#x27;Faria',
  'Churrasco premium para casamentos, formaturas e eventos corporativos: cortes nobres na brasa, assadores e serviço à mesa em Cesário Lange e região.',
  '{"titulo":"Churrasco Premium para Eventos","subtitulo":"Cortes nobres, ponto controlado e serviço contínuo. O churrasco premium do D&#x27;Faria é preparado no local do evento e servido no ritmo da festa.","imagem":{"src":"/og-dfaria.jpg","alt":"Churrasco Premium para Eventos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Como funciona","texto":"A operação é montada no local, com assadores, equipe de corte e serviço. O cardápio de cortes é definido na proposta, conforme o número de convidados e o formato do evento.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Combina com","texto":"Ilhas de frios e finger foods na recepção, estações gastronômicas e sobremesas — conforme a proposta contratada.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'parrilla',
  '🇦🇷 Parrilla Argentina',
  'Gastronomia',
  '/gastronomia/parrilla-argentina',
  'Parrilla Argentina para Eventos | D&#x27;Faria',
  'Parrilla argentina em eventos: assados no fogo, corte na hora e apresentação como parte da experiência gastronômica do D&#x27;Faria.',
  '{"titulo":"Parrilla Argentina para Eventos","subtitulo":"A parrilla é gastronomia e cena ao mesmo tempo: o fogo fica à vista, o corte acontece na frente do convidado e o serviço segue quente do início ao fim.","imagem":{"src":"/og-dfaria.jpg","alt":"Parrilla Argentina para Eventos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"A experiência","texto":"Grelha em brasa, controle de ponto e corte no momento do serviço. Uma estação que concentra atenção e alimenta bem.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Estrutura","texto":"Equipamento, equipe e peças de serviço acompanham a proposta contratada.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Costela de Chão","Ilhas de Frios e Finger Foods","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'costela-de-chao',
  '🔥 Costela no Fogo de Chão',
  'Gastronomia',
  '/gastronomia/costela-de-chao',
  'Costela de Chão para Eventos | D&#x27;Faria Gastronomia e Eventos',
  'Costela de chão assada em fogo lento como estação especial do evento, com apresentação e serviço executados pela equipe do D&#x27;Faria.',
  '{"titulo":"Costela de Chão para Eventos","subtitulo":"Fogo baixo, tempo longo e paciência. A costela de chão é uma estação de presença: ela marca o ambiente antes mesmo de ser servida.","imagem":{"src":"/og-dfaria.jpg","alt":"Costela de Chão para Eventos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Preparo","texto":"A peça é assada no local, em cocção lenta ao redor do fogo, acompanhada pela equipe durante todo o processo.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Apresentação","texto":"A estação pode ser posicionada como atração do evento, com corte e serviço diante dos convidados.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Ilhas de Frios e Finger Foods","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'frios-finger-food',
  '🧀 Frios & Finger Food',
  'Gastronomia',
  '/frios-e-finger-food',
  'Ilhas de Frios e Finger Foods | D&#x27;Faria',
  'Ilhas de frios e finger foods para casamentos, festas de 15 anos, aniversários e eventos corporativos, com montagem, mobiliário, enxoval e peças de serviço.',
  '{"titulo":"Ilhas de Frios e Finger Foods","subtitulo":"As ilhas de frios e finger foods abrem o evento. É o primeiro contato do convidado com a mesa — e por isso recebem cuidado de montagem, apresentação e reposição.","imagem":{"src":"/og-dfaria.jpg","alt":"Ilhas de Frios e Finger Foods"}}'::jsonb,
  '[{"id":"sec-1","titulo":"O que compõe","texto":"Conforme a proposta contratada, a montagem pode envolver:","imagem":null,"itens":["Frios","Finger foods","Esculturas em frutas","Mobiliário e enxoval","Louças e peças de serviço","Montagem e apresentação no local"]},{"id":"sec-2","titulo":"Para quais eventos","texto":"Casamentos, festas de 15 anos, aniversários e eventos corporativos.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"Fotos reais","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Ilhas de frios e finger foods do D’Faria","texto":"Registros de tábuas de frios, canapés, mini sanduíches e porções individuais servidos em eventos atendidos pelo D’Faria.\n\nPeça central\n\nA terrine de roquefort com nozes chega à mesa servida em uma tela, como um quadro que abre a ilha. O acabamento é feito na hora, com ervas frescas, e ao redor ficam pães, torradas e antepastos que a acompanham.\n\nFinger foods\n\nPorções individuais pensadas para serem servidas em um único movimento: cones de massa crocante recheados com tabule, finalizados com hortelã e montados em tábuas de madeira.\n\nServiço\n\nDurante a recepção, a equipe do D’Faria circula entre os convidados servindo os finger foods em bandejas — o cardápio chega fresco, na medida, sem que ninguém precise sair do lugar.\n\nQueijos\n\nQueijos como o brie entram na ilha acompanhados de mel, laranja e nozes — um contraste doce e fresco junto aos frios e pães da recepção.\n\nFrios\n\nSalames, queijos, batatinhas, tomates cereja e frutas da estação: a tábua de frios que costuma reunir os primeiros grupos de convidados em volta da mesa.\n\nGaleria","imagem":null,"itens":[]},{"id":"sec-5","titulo":"Mais fotos dos eventos","texto":"Registros de tábuas de frios, canapés, mini sanduíches e porções individuais servidos em eventos atendidos pelo D’Faria.","imagem":null,"itens":[]},{"id":"sec-6","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-7","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-8","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-9","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-10","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-11","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'esculturas',
  '🍉 Esculturas em Frutas',
  'Gastronomia',
  '/gastronomia/esculturas-em-frutas',
  'Esculturas em Frutas | D&#x27;Faria Gastronomia e Eventos',
  'Esculturas em frutas como elemento de apresentação das ilhas e estações gastronômicas do D&#x27;Faria em casamentos e eventos.',
  '{"titulo":"Esculturas em Frutas","subtitulo":"Trabalho manual que dá volume, cor e centro às ilhas. As esculturas em frutas compõem a apresentação das mesas e estações.","imagem":{"src":"/og-dfaria.jpg","alt":"Esculturas em Frutas"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Onde aparecem","texto":"Compondo ilhas de frios e finger foods, mesas de recepção e estações gastronômicas, conforme a proposta contratada.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Veja também","texto":"Arte &amp; Maestria Manual","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Casamentos","Eventos Corporativos"]},{"id":"sec-3","titulo":"Galeria de Esculturas em Frutas","texto":"Cada escultura é uma obra única produzida artesanalmente pelo chef Cristiano de Faria e equipe para encantar seus convidados e coroar a apresentação gastronômica do seu evento.\n\nComposição monumental com melancias entalhadas em flor e mensagem festiva, ladeada por coroas de abacaxi e folhas de palmeira.\n\nEscultura de cisne em melão espanhol com melancia em pétalas e casal de pássaros esculpidos, cercada por seleção de frutas frescas.\n\nMelancia floral central com barquetes de abacaxi cortados em leque, cisne em maçã verde e cascata de uvas e cerejas.\n\nGrau máximo de precisão em camadas tridimensionais que revelam o degradê natural da casca branca à polpa vermelha viva.\n\nEscultura delicada com textura aveludada nas pétalas, montada especialmente para ilhas de alta sofisticação.\n\nEntalhe rendado na casca do melão amarelo formando uma alça perfeita, preenchida com morangos frescos e uvas selecionadas.\n\nPássaros esculpidos diretamente na coroa do abacaxi com morangos silvestres, kiwis laminados e melão.\n\nPadrão floral concêntrico esculpido à mão livre sobre melancia fresca, acompanhado de fatias triangulares para os convidados.\n\nDetalhe dos cortes em ângulo preciso com detalhes foliares esculpidos aproveitando a própria casca verde.\n\nTrabalho de tipografia na casca com moldura de rosas em três dimensões sobre farta base de mangas, pêssegos e ameixas.\n\nCubos refrescantes de mamão papaya com coração de melão esculpido e flor de gomos de laranja com cereja marrasquino.\n\nComposição de Ano Novo com cortes chanfrados e contraste marcante entre o verde da casca e o vermelho da polpa.\n\nGrande arranjo de celebração com flor de mamão com kiwi ao centro e abundância de frutas da estação.\n\nLetreiro entalhado em melancia rodeado por maçãs gala, ameixas frescas, peras williams e uvas thompson.\n\nEntalhe rendado na melancia com leque de pétalas, kiwis e cerejas frescas.\n\nDeseja uma escultura personalizada com o tema ou monograma do seu evento?","imagem":null,"itens":[]},{"id":"sec-4","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'estacoes',
  '🍽️ Estações Gastronômicas',
  'Gastronomia',
  '/gastronomia/estacoes-gastronomicas',
  'Estações Gastronômicas | D&#x27;Faria Gastronomia e Eventos',
  'Estações gastronômicas montadas no local do evento, com preparo e serviço ao vivo pela equipe do D&#x27;Faria.',
  '{"titulo":"Estações Gastronômicas","subtitulo":"Estações distribuem o fluxo de convidados e transformam o serviço em experiência. Cada uma é montada com equipe, equipamento e peças próprias.","imagem":{"src":"/og-dfaria.jpg","alt":"Estações Gastronômicas"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Montagem","texto":"A quantidade e o tipo de estação são definidos pelo número de convidados, pelo espaço disponível e pelo formato do evento.","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Composição possível","texto":"Estações podem incluir churrasco premium, parrilla argentina, costela de chão, ilhas de frios e finger foods e roda-gigante, quando fizer parte da proposta.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Veja também","texto":"","imagem":null,"itens":["Churrasco Premium","Parrilla Argentina","Costela de Chão","Casamentos","Eventos Corporativos"]},{"id":"sec-4","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'locacao',
  '🪑 Locação de Materiais',
  'Serviços',
  '/alugue-material-para-festa',
  'D’Faria Locações | Aluguel de Materiais para Festas em Cesário Lange',
  'Aluguel de materiais para festas em Cesário Lange e região: mesas, cadeiras, louças, rechauds, suqueiras, suportes e utensílios. Consulte o D’Faria Locações.',
  '{"titulo":"O D’Faria Locações — Aluguel de Materiais para Festas e Eventos","subtitulo":"A operação que você conheceu como FAÇA A FESTA agora está em uma nova fase: o D’Faria Locações. Seguimos com mesas, cadeiras, louças, copos, taças, toalhas e outros materiais para festas e eventos — prontos para deixar a sua comemoração completa, do jantar em casa à festa grande.","imagem":{"src":"/og-dfaria.jpg","alt":"O D’Faria Locações — Aluguel de Materiais para Festas e Eventos"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Materiais disponíveis para locação","texto":"Todas as fotos são dos materiais reais que ficam à disposição para aluguel.\n\nConjuntos para acomodar os convidados com conforto, em qualquer tamanho de festa.\n\nConsultar disponibilidade Cadeira plástica branca Consultar disponibilidade Mesas e cadeiras montadas para o evento Consultar disponibilidade Mesa retangular dobrável Consultar disponibilidade D’Faria Locações\n\nMesas e cadeiras conferidas peça por peça antes de cada locação: limpas, firmes e prontas para acomodar seus convidados com conforto do início ao fim da festa.\n\nMontagem clássica de salão: mesa redonda vestida e cadeiras com capa, na cor que combinar com a sua festa.\n\nConsultar disponibilidade Mesa redonda com toalha azul marinho Consultar disponibilidade Mesa redonda com toalha branca Consultar disponibilidade D’Faria Locações\n\nToalhas e capas lavadas e passadas com o mesmo cuidado que o D’Faria dedica aos seus próprios eventos, para que cada mesa chegue impecável ao seu salão.\n\nPeças para montar a mesa posta e servir bebidas com apresentação bonita.\n\nConsultar disponibilidade Prato raso de porcelana Consultar disponibilidade Taça Paulista Consultar disponibilidade Taça Diamond Consultar disponibilidade Xícara com pires e colher Consultar disponibilidade D’Faria Locações\n\nPratos, taças e xícaras são higienizados e revisados um a um. A Taça Paulista e a Taça Diamond dão brilho à mesa posta e valorizam cada brinde.\n\nD’Faria Locações\n\nPratos, taças e xícaras são higienizados e revisados um a um. A Taça Paulista e a Taça Diamond dão brilho à mesa posta e valorizam cada brinde.\n\nToalhas xadrez em várias cores para dar identidade à decoração da festa.\n\nConsultar disponibilidade D’Faria Locações\n\nToalhas em várias cores para compor a decoração da sua festa. Cada peça é lavada, conferida e dobrada com cuidado, pronta para deixar o ambiente acolhedor e bem apresentado.\n\nD’Faria Locações\n\nToalhas em várias cores para compor a decoração da sua festa. Cada peça é lavada, conferida e dobrada com cuidado, pronta para deixar o ambiente acolhedor e bem apresentado.\n\nBandejas, panelas e suportes para preparar e servir com organização.\n\nConsultar disponibilidade Rechaud retangular com cuba única Consultar disponibilidade Rechaud redondo com tampa de vidro Consultar disponibilidade Rechaud redondo com alças Consultar disponibilidade Bandejas redondas de inox Consultar disponibilidade Panelões de alumínio Consultar disponibilidade Talheres (garfos e facas) Consultar disponibilidade Suporte de madeira em três andares Consultar disponibilidade Roda gigante para frios, doces ou finger foods Consultar disponibilidade Samovar em prata para chá ou café Consultar disponibilidade Samovar prateado ornamentado para café Consultar disponibilidade Açucareiro de inox com tampa Consultar disponibilidade Suqueira de vidro com torneira Consultar disponibilidade Panela de barro com tampa Consultar disponibilidade Conjunto de panelas de barro com tampa Consultar disponibilidade Travessa redonda de vidro Consultar disponibilidade Suporte redondo em três andares Consultar disponibilidade Suportes para buffet e finger foods Consultar disponibilidade Espátula de inox para bolo Consultar disponibilidade Pegador de massa de inox Consultar disponibilidade Pegador de inox dentado Consultar disponibilidade D’Faria Locações\n\nRéchauds, bandejas, samovares e suportes são mantidos limpos e polidos, para que a apresentação dos alimentos seja tão bonita quanto o sabor.\n\nApoio para bebidas e cozinha, para a operação do evento funcionar sem improviso.\n\nConsultar disponibilidade Fogão industrial 3 bocas Consultar disponibilidade Estrutura reforçada do fogão industrial Consultar disponibilidade Chapa dupla para crepe francês Consultar disponibilidade Garrafa térmica de inox Consultar disponibilidade Acervo de materiais para locação Consultar disponibilidade Salão montado com os nossos materiais de locação. Os materiais também acompanham os eventos que o D’Faria atende em condomínios da região, como o Ninho Verde I Eco Residence .\n\nCesário Lange e região","imagem":null,"itens":["Conjunto de mesa com 4 cadeiras Consultar disponibilidade","Cadeira plástica branca Consultar disponibilidade","Mesas e cadeiras montadas para o evento Consultar disponibilidade","Mesa retangular dobrável Consultar disponibilidade","D’Faria Locações Conforto para receber Mesas e cadeiras conferidas peça por peça antes de cada locação: limpas, firmes e prontas para acomodar seus convidados com conforto do início ao fim da festa.","Mesa redonda com toalha de renda branca Consultar disponibilidade","Mesa redonda com toalha azul marinho Consultar disponibilidade","Mesa redonda com toalha branca Consultar disponibilidade","D’Faria Locações Salão vestido com elegância Toalhas e capas lavadas e passadas com o mesmo cuidado que o D’Faria dedica aos seus próprios eventos, para que cada mesa chegue impecável ao seu salão.","Prato raso branco trabalhado Consultar disponibilidade"]},{"id":"sec-2","titulo":"Locação de materiais para festas em Cesário Lange e região","texto":"O D’Faria fica na R. Quinze de Novembro, 910 , Centro , em Cesário Lange/SP. Daqui atendemos festas e eventos na cidade e na região, com o mesmo cuidado do buffet em Cesário Lange . Se preferir o evento completo, conheça também os cardápios , as Ilhas de Frios e Finger Foods ou peça um orçamento .\n\nComo funciona","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Quatro passos até a sua festa montada","texto":"Veja o catálogo e separe o que a sua festa precisa.\n\nDiga o dia do evento e quantas peças você quer.\n\nConferimos o estoque para a data informada.\n\nAcertamos entrega, retirada e os detalhes finais.\n\nPerguntas frequentes","imagem":null,"itens":["01 Escolha os materiais Veja o catálogo e separe o que a sua festa precisa.","02 Informe data e quantidade Diga o dia do evento e quantas peças você quer.","03 Consultamos a disponibilidade Conferimos o estoque para a data informada.","04 Combinamos a locação Acertamos entrega, retirada e os detalhes finais."]},{"id":"sec-4","titulo":"Dúvidas sobre a locação","texto":"Mesas e cadeiras, toalhas e capas, louças, copos, taças, xícaras, rechauds, bandejas, panelas, talheres, suportes para buffet e finger foods, samovares, suqueira, champanheira, fogão industrial, chapa para crepe e garrafa térmica. Todos os itens do catálogo aparecem com foto real.\n\nNão. A locação atende festas com ou sem buffet contratado do D’Faria.\n\nO D’Faria fica em Cesário Lange/SP e atende a cidade e a região, incluindo condomínios como o Ninho Verde I Eco Residence.\n\nPelo WhatsApp da locação, (15) 99769-7332. Informe a data do evento, os materiais e as quantidades para conferirmos o estoque.","imagem":null,"itens":[]},{"id":"sec-5","titulo":"Vai fazer uma festa?","texto":"Alugue o material que você precisa.\n\nConsultar disponibilidade pelo WhatsApp FAÇA A FESTA · (15) 99769-7332\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-6","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-7","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-8","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-9","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-10","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{"faq":[{"pergunta":"Quais materiais o D’Faria Locações tem para alugar?","resposta":"Mesas e cadeiras, toalhas e capas, louças, copos, taças, xícaras, rechauds, bandejas, panelas, talheres, suportes para buffet e finger foods, samovares, suqueira, champanheira, fogão industrial, chapa para crepe e garrafa térmica. Todos os itens do catálogo aparecem com foto real."},{"pergunta":"Preciso contratar o buffet para alugar os materiais?","resposta":"Não. A locação atende festas com ou sem buffet contratado do D’Faria."},{"pergunta":"Qual região o D’Faria Locações atende?","resposta":"O D’Faria fica em Cesário Lange/SP e atende a cidade e a região, incluindo condomínios como o Ninho Verde I Eco Residence."},{"pergunta":"Como consulto a disponibilidade?","resposta":"Pelo WhatsApp da locação, (15) 99769-7332. Informe a data do evento, os materiais e as quantidades para conferirmos o estoque."}]}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'galeria',
  '📸 Galeria de Fotos',
  'Mídia',
  '/galeria',
  'Galeria de Momentos Inesquecíveis | D&#x27;Faria',
  'Fotografias reais de eventos do D&#x27;Faria: ilhas de frios, churrasco, costela de chão, parrilla, finger foods, montagem e serviço.',
  '{"titulo":"Galeria de Momentos Inesquecíveis","subtitulo":"Fotografias de eventos realizados pelo D’Faria Gastronomia e Eventos: gastronomia, montagem, serviço e equipe.","imagem":{"src":"/og-dfaria.jpg","alt":"Galeria de Momentos Inesquecíveis"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-2","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-3","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-4","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-5","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-6","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{"galeria":[]}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'depoimentos',
  '⭐ Depoimentos de Clientes',
  'Institucional',
  '/depoimentos',
  'Depoimentos de clientes | D&#x27;Faria Gastronomia e Eventos',
  'Depoimentos reais de clientes do D&#x27;Faria e acesso às avaliações publicadas no perfil oficial da empresa no Google.',
  '{"titulo":"O que nossos clientes dizem","subtitulo":"Publicamos apenas avaliações reais de clientes, vindas do perfil oficial do D’Faria no Google.","imagem":{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Nota 5.0 com 61 avaliações no Google","texto":"Avaliações reais de clientes, publicadas no perfil oficial do D’Faria.\n\nCaroline Câncio de Oliveira · 2 semanas atrás\n\nLarissa Ferreira · um mês atrás\n\nEmilyn Monreal · um mês atrás\n\nElias Miguel Inácio Silvestre · 2 meses atrás\n\nMarili Aparecida · 2 meses atrás\n\nAvaliações publicadas no Perfil da Empresa no Google.","imagem":{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"},"itens":["★★★★★ “Quero agradecer ao buffet por todo o carinho, dedicação e profissionalismo! ❤️ Tudo estava maravilhoso, desde o atendimento até a organização, a comida e cada detalhe. Vocês fizeram parte de um momento muito especial e ajudaram a tornar os 15 anos da minha filha inesquecíveis. Foi tudo feito com muito capricho e amor! Gratidão por fazerem parte desse sonho! 🩵✨” Caroline Câncio de Oliveira · 2 semanas atrás Ver avaliação no Google","★★★★★ “Comida e atendimento SENSACIONAL! Nunca comi comida tão gostosa como comi nesses dias com esse buffet.” Larissa Ferreira · um mês atrás Ver avaliação no Google","★★★★★ “Nossa experiência com o buffet foi excelente! A comida claramente foi preparada com muito capricho, estava saborosa e muito bem temperada. A mesa foi muito bem servida e organizada, com bastante atenção aos detalhes. Além da qualidade da comida, destaco o atendimento. O Cristiano e toda a equipe foram extremamente solícitos, educados e colaborativos durante todo o evento. Mostraram-se flexíveis diante das nossas necessidades específicas, foram cuidadosos com os ajustes de horário e sempre muito responsivos aos feedbacks e às demandas que surgiram. Os profissionais apresentaram-se responsáveis, agradáveis, bem articulados na busca por soluções, transmitindo confiança. Certamente voltaremos a contratá-los em outras oportunidades. Recomendamos muito!” Emilyn Monreal · um mês atrás Ver avaliação no Google","★★★★★ “Quero deixar aqui o meu agradecimento especial ao Buffet D&#x27;Faria e Gastronomia Por todo o excelente serviço prestado. Foi tudo preparado com muito carinho, dedicação e profissionalismo, e isso fez toda a diferença. Agradeço de coração por todo o cuidado e atenção em cada detalhe. Recomendo muito o trabalho de vocês! Muito obrigado por fazerem parte desse momento e contribuírem para que tudo fosse ainda mais especial! 👏🏼❤️🍽️” Elias Miguel Inácio Silvestre · 2 meses atrás Ver avaliação no Google","★★★★★ “Contratar o D’Faria Gastronomia e Eventos foi uma das melhores decisões para o nosso evento. Desde o primeiro contato fomos atendidos com muito profissionalismo e atenção. A qualidade das carnes, especialmente a costela no fogo de chão e a parrilla, impressionou todos os convidados. A equipe foi extremamente educada, organizada e cuidou de cada detalhe com muito capricho. Recebemos muitos elogios pela comida e pelo atendimento. Tudo foi servido no tempo certo, com excelente apresentação e um sabor impecável. Recomendo de olhos fechados para quem procura um buffet de alto padrão e quer proporcionar uma experiência inesquecível aos convidados. Com certeza contrataremos novamente!” Marili Aparecida · 2 meses atrás Ver avaliação no Google"]},{"id":"sec-2","titulo":"A confiança se prova na mesa. Veja como o D’Faria é avaliado.","texto":"Avaliações reais de clientes, direto no perfil oficial no Google.","imagem":null,"itens":[]},{"id":"sec-3","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-4","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-5","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-6","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-7","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-8","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[{"src":"/reviews/caroline-cancio-de-oliveira.png","alt":"Foto de perfil de Caroline Câncio de Oliveira no Google"},{"src":"/reviews/larissa-ferreira.png","alt":"Foto de perfil de Larissa Ferreira no Google"},{"src":"/reviews/emilyn-monreal.png","alt":"Foto de perfil de Emilyn Monreal no Google"},{"src":"/reviews/elias-miguel-inacio-silvestre.png","alt":"Foto de perfil de Elias Miguel Inácio Silvestre no Google"},{"src":"/reviews/marili-aparecida.png","alt":"Foto de perfil de Marili Aparecida no Google"}]'::jsonb,
  '{}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'faq',
  '❓ Perguntas Frequentes (FAQ)',
  'Atendimento',
  '/faq',
  'Perguntas frequentes | D&#x27;Faria Gastronomia e Eventos',
  'Dúvidas sobre contratação de buffet, cardápio, degustação, equipe, estrutura, prazos, cidades atendidas e orçamento.',
  '{"titulo":"Perguntas frequentes","subtitulo":"As dúvidas mais comuns de quem está organizando um evento com o D’Faria.","imagem":{"src":"/og-dfaria.jpg","alt":"Perguntas frequentes"}}'::jsonb,
  '[{"id":"sec-1","titulo":"Eu vou transformar o seu evento em uma experiência memorável e inesquecível.","texto":"Conte a data, o local e o número de convidados. A partir daí montamos a proposta.\n\nSolicite seu orçamento Pedir pelo formulário D’Faria Gastronomia e Eventos\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-2","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-3","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-4","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ Painel do Chef","Contato","Orçamento"]},{"id":"sec-5","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-6","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]}]'::jsonb,
  '[]'::jsonb,
  '{"faq":[{"pergunta":"Quais tipos de eventos o D''Faria atende?","resposta":"Casamentos, eventos corporativos, formaturas, aniversários, festas de 15 anos, bodas, confraternizações e celebrações em geral, em diferentes portes."},{"pergunta":"Existem opções vegetarianas e veganas?","resposta":"Sim. O cardápio é montado junto com o cliente e pode contemplar opções vegetarianas e veganas, além de restrições alimentares informadas na fase de proposta."},{"pergunta":"Quanto custa contratar um buffet?","resposta":"O valor depende do número de convidados, do cardápio, do formato do serviço, da estrutura necessária e da distância até o local. Por isso a proposta é feita caso a caso, sem tabela fixa."},{"pergunta":"O que está incluído no buffet?","resposta":"Conforme a proposta contratada, o serviço pode envolver gastronomia, equipe especializada, mobiliário, enxoval, louças, prataria, réchauds, estações gastronômicas e a estrutura necessária para a execução do evento."},{"pergunta":"Com quanto tempo de antecedência devo contratar?","resposta":"Quanto antes, maior a disponibilidade de data — especialmente em alta temporada de casamentos e no fim de ano. Consulte a data desejada pelo WhatsApp para verificar a agenda."},{"pergunta":"Como funciona a degustação?","resposta":"A degustação é combinada durante a negociação da proposta, conforme o tipo de evento e o cardápio em estudo. Fale com a equipe para alinhar as condições."},{"pergunta":"O buffet fornece mesas, louças e réchauds?","resposta":"Sim, esses itens podem ser fornecidos conforme a proposta contratada, incluindo mobiliário, enxoval, louças, prataria e peças de serviço."},{"pergunta":"Como é dimensionada a equipe?","resposta":"A equipe é definida pelo número de convidados, pelo formato do serviço e pela estrutura do local, de modo a manter o ritmo de atendimento durante todo o evento."},{"pergunta":"O que acontece se o número de convidados mudar?","resposta":"Ajustes de número de convidados devem ser informados dentro do prazo combinado na proposta, para que cardápio, equipe e estrutura sejam redimensionados."},{"pergunta":"O D''Faria atende chácaras, sítios, condomínios, residências e empresas?","resposta":"Sim. O serviço é executado em chácaras, sítios, condomínios, residências, espaços de eventos e na própria sede das empresas."},{"pergunta":"O D''Faria atende eventos corporativos?","resposta":"Sim. Coffee breaks, reuniões, treinamentos, palestras, workshops, confraternizações, festas de fim de ano, comemorações de metas, aniversários empresariais, almoços, jantares, coquetéis e lançamentos."},{"pergunta":"O D''Faria atende eventos de grande porte?","resposta":"Sim. A experiência profissional de Cristiano D’Faria inclui a supervisão de uma grande operação realizada no Center Norte, em São Paulo, para aproximadamente 8.500 pessoas, com 850 mesas de 10 lugares, 12 pontos de buffet, 6 ilhas de open bar e centenas de profissionais envolvidos. Essa operação pertence à sua trajetória profissional anterior à criação do D’Faria Gastronomia e Eventos."},{"pergunta":"Como solicitar um orçamento preciso?","resposta":"Informe data, cidade e local, número aproximado de convidados, tipo de evento e serviço de interesse. Com esses dados a proposta sai mais próxima da realidade do seu evento."},{"pergunta":"O D''Faria atende quais cidades e regiões?","resposta":"Cesário Lange, Tatuí, Boituva, Cerquilho, Tietê, Itapetininga, Conchas, Pereiras e Porangaba, além de condomínios e espaços de eventos da região."},{"pergunta":"Como funciona a contratação e definição da proposta?","resposta":"Depois do primeiro contato, são levantadas as informações do evento, montada a proposta com cardápio, equipe e estrutura e, com o aceite, a data é reservada na agenda."}]}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());

INSERT INTO public.site_pages (id, nome, categoria, slug, meta_title, meta_description, hero, secoes, galeria, dados_extras, updated_at)
VALUES (
  'contato',
  '📞 Contato & Localização',
  'Atendimento',
  '/contato',
  'Contato | D&#x27;Faria Gastronomia e Eventos',
  'Fale com o D&#x27;Faria: R. Quinze de Novembro, 910, Centro, Cesário Lange - SP. Telefone e WhatsApp (15) 99683-4734.',
  '{"titulo":"Contato","subtitulo":"Fale com o D’Faria por telefone, WhatsApp ou pelo formulário de orçamento.","imagem":{"src":"/og-dfaria.jpg","alt":"Contato"}}'::jsonb,
  '[{"id":"sec-1","titulo":"D&#x27;Faria Gastronomia e Eventos","texto":"","imagem":null,"itens":[]},{"id":"sec-2","titulo":"Canais oficiais","texto":"","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps","Instagram @dfariagastronomia","Facebook","Veja nossas avaliações no Google","👨‍🍳 Painel do Chef"]},{"id":"sec-3","titulo":"Como chegar","texto":"","imagem":null,"itens":[]},{"id":"sec-4","titulo":"A confiança se prova na mesa. Veja como o D’Faria é avaliado.","texto":"Avaliações reais de clientes, direto no perfil oficial no Google.\n\nDesde 2016\n\nD&#x27;Faria Gastronomia e Eventos . R. Quinze de Novembro, 910 – Centro Cesário Lange – SP · CEP 18285-049 Brasil\n\nAtendimento 09:00 – 17:00","imagem":null,"itens":["Instagram","Facebook","WhatsApp","Google Maps"]},{"id":"sec-5","titulo":"Eventos","texto":"","imagem":null,"itens":["Casamentos","Eventos Corporativos","Formaturas","Aniversários, Bodas e Celebrações","Churrasco para Empresas"]},{"id":"sec-6","titulo":"Gastronomia","texto":"","imagem":null,"itens":["Cardápios","Churrasco Premium","Parrilla Argentina","Costela de Chão","Ilhas de Frios e Finger Foods","Esculturas em Frutas","Estações Gastronômicas"]},{"id":"sec-7","titulo":"Institucional","texto":"","imagem":null,"itens":["O D’Faria","Galeria","Depoimentos","FAQ","Contato","Orçamento"]},{"id":"sec-8","titulo":"Regiões atendidas","texto":"","imagem":null,"itens":["Cesário Lange","Tatuí","Porangaba","Conchas","Cerquilho","Pereiras","Tietê","Residencial Village Manacá","Ninho Verde I Eco Residence","Colina das Estrelas"]},{"id":"sec-9","titulo":"Canais oficiais","texto":"© 2026 D&#x27;Faria Gastronomia e Eventos","imagem":null,"itens":["Instagram","Facebook","Veja nossas avaliações no Google"]}]'::jsonb,
  '[]'::jsonb,
  '{"contato":{"whatsapp_display":"(15) 99683-4734","whatsapp_numero":"5515996834734","telefone_display":"(15) 3287-1498","telefone_numero":"+551532871498","email":"contato@dfariagastronomia.com.br","endereco":"Rua 15 de Novembro, 910 — Centro, Cesário Lange - SP, 18285-000","horario":"Segunda a Sábado, das 08h às 18h","instagram":"https://www.instagram.com/dfariagastronomia/"}}'::jsonb,
  timezone('utc'::text, now())
)
ON CONFLICT (id) DO UPDATE SET
  nome = EXCLUDED.nome,
  categoria = EXCLUDED.categoria,
  slug = EXCLUDED.slug,
  meta_title = EXCLUDED.meta_title,
  meta_description = EXCLUDED.meta_description,
  hero = EXCLUDED.hero,
  secoes = EXCLUDED.secoes,
  galeria = EXCLUDED.galeria,
  dados_extras = EXCLUDED.dados_extras,
  updated_at = timezone('utc'::text, now());
