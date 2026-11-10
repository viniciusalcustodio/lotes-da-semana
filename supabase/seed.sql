-- Lotes da Semana — sample data
-- ALL ROASTERS, LOTS AND PRICES BELOW ARE FICTIONAL, for demo purposes only.
-- Regions and varieties are real Brazilian coffee regions/varieties.

insert into public.roasters (name, city, state, website, ships_nationwide) values
  ('Torra Fina Mantiqueira', 'Carmo de Minas', 'MG', 'https://example.com/torra-fina',   true),
  ('Grão Alto Cerrado',      'Patrocínio',     'MG', 'https://example.com/grao-alto',    true),
  ('Casa Chapada',           'Piatã',          'BA', 'https://example.com/casa-chapada', true),
  ('Caparaó Lab',            'Alto Caparaó',   'MG', 'https://example.com/caparao-lab',  true),
  ('Mogiana Torrefação',     'Franca',         'SP', 'https://example.com/mogiana',      false),
  ('Serra Sul Cafés',        'Curitiba',       'PR', 'https://example.com/serra-sul',    true);

insert into public.lots
  (roaster_id, name, producer, farm, region, state, variety, process, roast, sca_score,
   tasting_notes, brew_methods, weight_g, price_brl, url, available, beginner_friendly, last_checked_at)
values
  ((select id from public.roasters where name = 'Torra Fina Mantiqueira'),
   'Bourbon Amarelo Natural', 'Família Pereira', 'Sítio Boa Vista', 'Mantiqueira de Minas', 'MG',
   'Bourbon Amarelo', 'natural', 'media_clara', 86.5,
   '{chocolate ao leite,caramelo,laranja}', '{v60,aeropress,prensa}', 250, 69.90,
   'https://example.com/torra-fina/bourbon-amarelo', true, true, now() - interval '1 day'),

  ((select id from public.roasters where name = 'Torra Fina Mantiqueira'),
   'Geisha Lavado — Microlote', 'Ana Ribeiro', 'Fazenda Serra Verde', 'Mantiqueira de Minas', 'MG',
   'Geisha', 'lavado', 'clara', 89.0,
   '{jasmim,bergamota,pêssego}', '{v60}', 100, 89.00,
   'https://example.com/torra-fina/geisha', true, false, now() - interval '2 days'),

  ((select id from public.roasters where name = 'Grão Alto Cerrado'),
   'Mundo Novo Cereja Descascado', 'Coop. Exemplo', 'Fazenda Planalto', 'Cerrado Mineiro', 'MG',
   'Mundo Novo', 'cereja_descascado', 'media', 84.0,
   '{nozes,chocolate amargo,açúcar mascavo}', '{aeropress,espresso,prensa}', 500, 79.90,
   'https://example.com/grao-alto/mundo-novo', true, true, now() - interval '3 days'),

  ((select id from public.roasters where name = 'Grão Alto Cerrado'),
   'Arara Fermentado Anaeróbico', 'João Matos', 'Sítio Lagoa', 'Cerrado Mineiro', 'MG',
   'Arara', 'anaerobico', 'media_clara', 88.0,
   '{frutas vermelhas,vinho,cacau}', '{v60,aeropress}', 250, 98.00,
   'https://example.com/grao-alto/arara', true, false, now() - interval '1 day'),

  ((select id from public.roasters where name = 'Casa Chapada'),
   'Catuaí Vermelho Honey', 'Maria Souza', 'Fazenda Piatã Alta', 'Chapada Diamantina', 'BA',
   'Catuaí Vermelho', 'honey', 'media_clara', 87.0,
   '{mel,damasco,rapadura}', '{v60,aeropress}', 250, 84.90,
   'https://example.com/casa-chapada/catuai-honey', true, true, now() - interval '4 days'),

  ((select id from public.roasters where name = 'Casa Chapada'),
   'Red Bourbon Natural', 'Pedro Lima', 'Sítio Cachoeira', 'Chapada Diamantina', 'BA',
   'Bourbon Vermelho', 'natural', 'media', 86.0,
   '{chocolate,frutas secas,canela}', '{aeropress,espresso,prensa}', 250, 74.90,
   'https://example.com/casa-chapada/red-bourbon', true, true, now() - interval '9 days'),  -- stale: hidden from the weekly view

  ((select id from public.roasters where name = 'Caparaó Lab'),
   'Catucaí Amarelo Lavado', 'Irmãos Alves', 'Sítio Pico da Bandeira', 'Caparaó', 'MG',
   'Catucaí Amarelo', 'lavado', 'clara', 87.5,
   '{limão siciliano,chá preto,flor de laranjeira}', '{v60}', 250, 92.00,
   'https://example.com/caparao-lab/catucai', true, false, now() - interval '2 days'),

  ((select id from public.roasters where name = 'Caparaó Lab'),
   'Blend da Casa', 'Vários produtores', null, 'Caparaó', 'MG',
   'Catuaí + Bourbon', 'natural', 'media', 83.5,
   '{chocolate,castanha,caramelo}', '{aeropress,espresso,prensa,v60}', 500, 64.90,
   'https://example.com/caparao-lab/blend', true, true, now() - interval '1 day'),

  ((select id from public.roasters where name = 'Mogiana Torrefação'),
   'Topázio Natural', 'Família Rezende', 'Fazenda Santa Clara', 'Alta Mogiana', 'SP',
   'Topázio', 'natural', 'media', 85.0,
   '{chocolate ao leite,avelã,baunilha}', '{aeropress,espresso,prensa}', 250, 59.90,
   'https://example.com/mogiana/topazio', true, true, now() - interval '5 days'),

  ((select id from public.roasters where name = 'Mogiana Torrefação'),
   'Yellow Icatu Fermentado', 'Lucas Prado', 'Sítio Ipê', 'Alta Mogiana', 'SP',
   'Icatu Amarelo', 'fermentado', 'media_clara', 86.5,
   '{abacaxi,melaço,especiarias}', '{v60,aeropress}', 250, 82.00,
   'https://example.com/mogiana/icatu', false, false, now() - interval '1 day'),  -- sold out: hidden

  ((select id from public.roasters where name = 'Serra Sul Cafés'),
   'Catuaí Amarelo Natural', 'Sítio Exemplo', 'Sítio Recanto', 'Norte Pioneiro', 'PR',
   'Catuaí Amarelo', 'natural', 'media', 84.5,
   '{caramelo,chocolate,maçã}', '{aeropress,v60,prensa}', 250, 62.00,
   'https://example.com/serra-sul/catuai', true, true, now() - interval '2 days'),

  ((select id from public.roasters where name = 'Serra Sul Cafés'),
   'Obatã Lavado', 'Cooperativa Exemplo', null, 'Norte Pioneiro', 'PR',
   'Obatã', 'lavado', 'media_clara', 85.5,
   '{uva verde,mel,amêndoa}', '{v60,aeropress}', 250, 72.00,
   'https://example.com/serra-sul/obata', true, false, now() - interval '6 days');
