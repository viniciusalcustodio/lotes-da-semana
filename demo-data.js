// Local copy of the lots that supabase/seed.sql makes visible in the view `lotes_da_semana`.
// ALL ROASTERS, LOTS AND PRICES ARE FICTIONAL. Used only when the database is unreachable
// or its sample dates have expired. Keep in sync with seed.sql.
window.DEMO_LOTS = (() => {
  const R = {
    torra: ["Torra Fina Mantiqueira", "Carmo de Minas", "MG"],
    grao: ["Grão Alto Cerrado", "Patrocínio", "MG"],
    chapada: ["Casa Chapada", "Piatã", "BA"],
    caparao: ["Caparaó Lab", "Alto Caparaó", "MG"],
    mogiana: ["Mogiana Torrefação", "Franca", "SP"],
    serra: ["Serra Sul Cafés", "Curitiba", "PR"]
  };
  const lot = (roaster, name, producer, farm, region, state, variety, process, roast, sca_score,
               tasting_notes, brew_methods, weight_g, price_brl, path, beginner_friendly, days) => ({
    name, producer, farm, region, state, variety, process, roast, sca_score, tasting_notes, brew_methods,
    weight_g, price_brl, price_per_100g: Math.round(price_brl / weight_g * 10000) / 100,
    url: "https://example.com/" + path, beginner_friendly,
    last_checked_at: new Date(Date.now() - days * 86400000).toISOString(),
    roaster_name: R[roaster][0], roaster_city: R[roaster][1], roaster_state: R[roaster][2]
  });
  return [
    lot("torra", "Bourbon Amarelo Natural", "Família Pereira", "Sítio Boa Vista", "Mantiqueira de Minas", "MG",
      "Bourbon Amarelo", "natural", "media_clara", 86.5, ["chocolate ao leite", "caramelo", "laranja"],
      ["v60", "aeropress", "prensa"], 250, 69.90, "torra-fina/bourbon-amarelo", true, 1),
    lot("torra", "Geisha Lavado — Microlote", "Ana Ribeiro", "Fazenda Serra Verde", "Mantiqueira de Minas", "MG",
      "Geisha", "lavado", "clara", 89.0, ["jasmim", "bergamota", "pêssego"],
      ["v60"], 100, 89.00, "torra-fina/geisha", false, 2),
    lot("grao", "Mundo Novo Cereja Descascado", "Coop. Exemplo", "Fazenda Planalto", "Cerrado Mineiro", "MG",
      "Mundo Novo", "cereja_descascado", "media", 84.0, ["nozes", "chocolate amargo", "açúcar mascavo"],
      ["aeropress", "espresso", "prensa"], 500, 79.90, "grao-alto/mundo-novo", true, 3),
    lot("grao", "Arara Fermentado Anaeróbico", "João Matos", "Sítio Lagoa", "Cerrado Mineiro", "MG",
      "Arara", "anaerobico", "media_clara", 88.0, ["frutas vermelhas", "vinho", "cacau"],
      ["v60", "aeropress"], 250, 98.00, "grao-alto/arara", false, 1),
    lot("chapada", "Catuaí Vermelho Honey", "Maria Souza", "Fazenda Piatã Alta", "Chapada Diamantina", "BA",
      "Catuaí Vermelho", "honey", "media_clara", 87.0, ["mel", "damasco", "rapadura"],
      ["v60", "aeropress"], 250, 84.90, "casa-chapada/catuai-honey", true, 4),
    lot("caparao", "Catucaí Amarelo Lavado", "Irmãos Alves", "Sítio Pico da Bandeira", "Caparaó", "MG",
      "Catucaí Amarelo", "lavado", "clara", 87.5, ["limão siciliano", "chá preto", "flor de laranjeira"],
      ["v60"], 250, 92.00, "caparao-lab/catucai", false, 2),
    lot("caparao", "Blend da Casa", "Vários produtores", null, "Caparaó", "MG",
      "Catuaí + Bourbon", "natural", "media", 83.5, ["chocolate", "castanha", "caramelo"],
      ["aeropress", "espresso", "prensa", "v60"], 500, 64.90, "caparao-lab/blend", true, 1),
    lot("mogiana", "Topázio Natural", "Família Rezende", "Fazenda Santa Clara", "Alta Mogiana", "SP",
      "Topázio", "natural", "media", 85.0, ["chocolate ao leite", "avelã", "baunilha"],
      ["aeropress", "espresso", "prensa"], 250, 59.90, "mogiana/topazio", true, 5),
    lot("serra", "Catuaí Amarelo Natural", "Sítio Exemplo", "Sítio Recanto", "Norte Pioneiro", "PR",
      "Catuaí Amarelo", "natural", "media", 84.5, ["caramelo", "chocolate", "maçã"],
      ["aeropress", "v60", "prensa"], 250, 62.00, "serra-sul/catuai", true, 2),
    lot("serra", "Obatã Lavado", "Cooperativa Exemplo", null, "Norte Pioneiro", "PR",
      "Obatã", "lavado", "media_clara", 85.5, ["uva verde", "mel", "amêndoa"],
      ["v60", "aeropress"], 250, 72.00, "serra-sul/obata", false, 6)
  ];
})();
