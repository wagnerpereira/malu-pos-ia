puts "🦷 Semeando base da Ficticiodonto..."

User.find_or_create_by!(email: "admin@ficticiodonto.coop.br") do |u|
  u.name = "Aline Cooperativa"
end

sectors_data = [
  {
    name: "Comercial",
    slug: "comercial",
    description: "Cuida de novas adesões, contratação de planos e dúvidas sobre valores não cobertos no FAQ.",
    contact_email: "comercial@ficticiodonto.coop.br",
    contact_phone: "(21) 4002-8922",
    business_hours: "Seg a Sex · 8h às 18h",
    keywords: "contratar, comprar, adesão, venda, preço, valor, plano, orçamento, desconto"
  },
  {
    name: "Financeiro",
    slug: "financeiro",
    description: "Atende questões de boletos, segunda via, cobrança, mensalidade e renegociação.",
    contact_email: "financeiro@ficticiodonto.coop.br",
    contact_phone: "(21) 4002-8930",
    business_hours: "Seg a Sex · 9h às 17h",
    keywords: "boleto, cobrança, fatura, mensalidade, pagamento, débito, segunda via, parcela, atraso"
  },
  {
    name: "SAC",
    slug: "sac",
    description: "Recebe reclamações formais, pedidos de ouvidoria e qualquer demanda que pede atendimento humano.",
    contact_email: "sac@ficticiodonto.coop.br",
    contact_phone: "0800 642 0102",
    business_hours: "Atendimento 24h · 7 dias por semana",
    keywords: "reclamação, atendente, ouvidoria, insatisfeito, problema, falar com humano"
  }
]

sectors_data.each do |attrs|
  sector = Sector.find_or_initialize_by(slug: attrs[:slug])
  sector.assign_attributes(attrs.merge(active: true))
  sector.save!
end

puts "  ✅ #{Sector.count} setores"

faq_data = [
  { category: "Atendimento", position: 1, helpful_count: 312, question: "Quais são os horários de atendimento?",
    answer: "Atendemos em horários flexíveis para garantir que ninguém fique sem cuidar do sorriso:\n\n• Segunda a sexta: das 7h às 21h (plantão noturno para emergências até as 23h)\n• Sábados: das 8h às 16h\n• Domingos e feriados: apenas urgências via canal de WhatsApp" },
  { category: "Atendimento", position: 2, helpful_count: 187, question: "Onde a Ficticiodonto atende?",
    answer: "Temos unidades estrategicamente localizadas:\n\n• Unidade Central: Av. das Orquídeas, 1000 - Centro\n• Unidade Shopping: Praça de Alimentação, Piso L3\n• Unidade Norte: Rua dos Sorrisos, 45 - Bairro Industrial\n• Rede credenciada com mais de 50 consultórios parceiros em toda a região metropolitana" },
  { category: "Planos", position: 3, helpful_count: 421, question: "Quais os valores dos planos?",
    answer: "Os valores variam conforme a cobertura. Os planos base começam em:\n\n• Individual: a partir de R$ 49,90/mês\n• Familiar: a partir de R$ 129,90/mês (até 4 pessoas)\n• Empresarial: sob consulta (valores reduzidos conforme número de vidas)\n\nA taxa de adesão é gratuita para contratos anuais." },
  { category: "Planos", position: 4, helpful_count: 256, question: "Quais planos posso contratar?",
    answer: "Temos quatro modalidades:\n\n• Individual: focado em prevenção e estética para autonomia\n• Familiar: titular + cônjuge + dependentes até 24 anos, com odontopediatria inclusa\n• Coletivo (por adesão): para associações, sindicatos ou grupos de profissionais liberais\n• Empresarial: customizável a partir de 3 vidas, com FictiMóvel (unidade móvel na empresa)" },
  { category: "Carencias", position: 5, helpful_count: 198, question: "Como funcionam as carências?",
    answer: "As carências variam por tipo de procedimento:\n\n• 24 horas: para urgência e emergência em qualquer plano\n• 60 dias: para dentística (obturações) e cirurgias simples\n• 180 dias: para próteses e ortodontia avançada\n\nPlanos empresariais têm isenção total de carência." },
  { category: "Beneficios", position: 6, helpful_count: 142, question: "Quais benefícios o plano familiar oferece?",
    answer: "O plano familiar protege todo mundo de quem você gosta:\n\n• Cobertura especial para odontopediatria (atendimento infantil)\n• Aparelhos ortodônticos metálicos sem custo de manutenção\n• Prevenção preventiva para crianças inclusa\n• Limpezas semestrais para todos os dependentes" },
  { category: "Beneficios", position: 7, helpful_count: 89, question: "Como funciona o FictiMóvel para empresas?",
    answer: "O FictiMóvel é a nossa unidade móvel que vai até a sua empresa para realizar exames preventivos nos colaboradores, sem que ninguém precise sair do trabalho. Disponível para planos empresariais. Solicite avaliação pelo nosso comercial." },
  { category: "Atendimento", position: 8, helpful_count: 76, question: "Posso ser atendido em qualquer dentista da rede?",
    answer: "Sim! Você pode escolher qualquer um dos mais de 50 consultórios parceiros credenciados na região metropolitana, além das nossas 3 unidades próprias. Basta apresentar a carteirinha digital." },
  { category: "Financeiro", position: 9, helpful_count: 58, question: "Como faço para pagar minha mensalidade?",
    answer: "Aceitamos diversas formas de pagamento:\n\n• Débito automático em conta corrente\n• Boleto bancário mensal por email\n• Cartão de crédito recorrente\n• PIX (com 5% de desconto à vista anual)\n\nPara segunda via ou problemas com pagamento, fale com o setor Financeiro." }
]

FaqEntry.destroy_all
faq_data.each do |attrs|
  FaqEntry.create!(attrs.merge(published: true))
end
puts "  ✅ #{FaqEntry.count} perguntas frequentes"

articles_data = [
  { title: "Plano Individual", category: "Planos", tags: "individual, prevenção, estética",
    summary: "Cobertura completa para consultas de rotina, limpezas semestrais, radiografias e tratamentos de canal. Ideal para jovens profissionais e estudantes.",
    content: "O Plano Individual é focado na prevenção e estética para quem busca autonomia.\n\nCobertura:\n- Consultas de rotina ilimitadas\n- Limpezas semestrais\n- Radiografias odontológicas (panorâmica e periapical)\n- Tratamento de canal\n- Restaurações em resina\n\nDestaques:\n- Desconto de 20% em procedimentos de harmonização facial\n- Atendimento em todas as unidades próprias e rede credenciada\n- Aplicativo mobile com agendamento\n- Carência reduzida para urgências (24h)\n\nA partir de R$ 49,90/mês." },
  { title: "Plano Familiar", category: "Planos", tags: "familiar, dependentes, odontopediatria, ortodontia",
    summary: "Inclui titular, cônjuge e dependentes até 24 anos. Cobertura especial para odontopediatria e ortodontia metálica sem custo adicional.",
    content: "O Plano Familiar oferece o melhor custo-benefício para proteger o sorriso de quem você ama.\n\nQuem pode entrar:\n- Titular\n- Cônjuge ou companheiro(a)\n- Dependentes até 24 anos (filhos, enteados ou tutelados)\n\nCobertura especial:\n- Odontopediatria (atendimento infantil) com profissionais especializados\n- Aparelhos ortodônticos metálicos sem custo adicional de manutenção\n- Prevenção preventiva para crianças inclusa no pacote\n- Limpezas semestrais para todos os dependentes\n\nA partir de R$ 129,90/mês para até 4 pessoas. Cada dependente adicional: R$ 24,90/mês." },
  { title: "Plano Coletivo (por adesão)", category: "Planos", tags: "coletivo, sindicatos, associações",
    summary: "Modalidade com carência reduzida para procedimentos complexos, destinada a associações, sindicatos ou grupos de profissionais liberais.",
    content: "Para associações, sindicatos ou grupos organizados de profissionais liberais.\n\nDestaques:\n- Carência reduzida (50%) para procedimentos complexos como próteses e cirurgias\n- Preços de atacado para grupos organizados\n- Gestão centralizada via portal da entidade\n\nRequisito:\n- Comprovação de vínculo ativo com a entidade parceira\n\nValores sob consulta com o setor Comercial — depende do volume de vidas e do tipo de entidade." },
  { title: "Plano Empresarial", category: "Planos", tags: "empresarial, RH, FictiMóvel",
    summary: "Benefício corporativo a partir de 3 vidas, com isenção total de carência e o sistema FictiMóvel de atendimento na empresa.",
    content: "Um benefício corporativo que aumenta a produtividade e o bem-estar dos colaboradores.\n\nA partir de 3 vidas. Planos customizáveis para empresas de pequeno, médio e grande porte.\n\nDiferenciais:\n- FictiMóvel: nossa unidade móvel vai até a empresa realizar exames preventivos\n- Isenção total de carência\n- Gestão simplificada via portal do RH\n- Relatórios de utilização e indicadores de saúde bucal\n- Faturamento centralizado\n\nValores sob consulta. Negocie com o setor Comercial." },
  { title: "Carências e regras de utilização", category: "Normas e Carências", tags: "carência, regras, utilização",
    summary: "Carência de 24h para urgências, 60 dias para dentística e cirurgias simples e 180 dias para próteses e ortodontia avançada.",
    content: "REGRAS DE UTILIZAÇÃO\n\nCarência de 24 horas\n- Urgência e emergência em qualquer plano (dor, trauma, hemorragia)\n\nCarência de 60 dias\n- Dentística (obturações)\n- Cirurgias simples (extração de dente comum)\n- Periodontia básica (limpeza profunda)\n\nCarência de 180 dias\n- Próteses (totais e parciais)\n- Ortodontia avançada\n- Implantes (em planos que cobrem)\n- Cirurgias complexas\n\nIsenção de carência\n- Planos Empresariais têm isenção total\n- Migração de outro plano odontológico ativo (com comprovação)" },
  { title: "Como funciona o atendimento de emergência", category: "Atendimento", tags: "emergência, urgência, plantão",
    summary: "Plantão até as 23h em dias úteis. Domingos e feriados via WhatsApp.",
    content: "ATENDIMENTO DE EMERGÊNCIA\n\nDe segunda a sexta\n- Atendimento normal: 7h às 21h\n- Plantão noturno (emergência): até as 23h na Unidade Central\n\nSábados\n- 8h às 16h em todas as unidades\n\nDomingos e feriados\n- Apenas urgências via canal de WhatsApp\n- Número: (21) 99999-1234\n- Tempo médio de resposta: 15 minutos\n\nO QUE É CONSIDERADO EMERGÊNCIA\n- Dor aguda persistente\n- Trauma dental (queda, batida)\n- Hemorragia bucal\n- Inchaço significativo\n- Quebra de prótese ou aparelho com lesão\n\nCarência de 24h se aplica para qualquer beneficiário ativo." },
  { title: "Performance dos nossos planos", category: "Benefícios", tags: "estatísticas, desempenho",
    summary: "Dados de utilização e taxa de renovação por modalidade.",
    content: "PERFORMANCE DOS PLANOS (último ciclo)\n\n• Individual — 1.250 usuários ativos · 85% de renovação\n• Familiar — 3.400 usuários ativos · 92% de renovação\n• Coletivo — 890 usuários ativos · 78% de renovação\n• Empresarial — 5.100 usuários ativos · 96% de renovação\n\nTOTAL: 10.640 vidas ativas na operadora.\n\nA alta taxa de renovação dos planos Familiar e Empresarial reflete o forte componente de prevenção e o atendimento humanizado da Ficticiodonto." }
]

KnowledgeArticle.destroy_all
articles_data.each do |attrs|
  KnowledgeArticle.create!(attrs.merge(published: true, views_count: rand(20..400)))
end
puts "  ✅ #{KnowledgeArticle.count} artigos da base"

if Rails.env.development? || ENV["SEED_FAKE_CONVERSATIONS"] == "1"
  puts "  💬 Gerando conversas fictícias..."
  Conversation.destroy_all

  cities = [
    [ "Rio de Janeiro", "RJ" ], [ "Niterói", "RJ" ], [ "São Gonçalo", "RJ" ],
    [ "Duque de Caxias", "RJ" ], [ "Nova Iguaçu", "RJ" ], [ "Petrópolis", "RJ" ],
    [ "Macaé", "RJ" ], [ "Volta Redonda", "RJ" ], [ "Campos dos Goytacazes", "RJ" ]
  ]
  names = [
    "Camila Souza", "Bruno Lima", "Patrícia Andrade", "Thiago Mendes",
    "Larissa Pereira", "Roberto Gomes", "Juliana Rocha", "Felipe Carvalho",
    "Aline Ribeiro", "Marcos Santos", nil, nil, nil
  ]
  resolutions_dist = (
    %w[faq] * 14 + %w[knowledge] * 6 + %w[redirected] * 8 + %w[abandoned] * 2
  )

  comercial = Sector.find_by!(slug: "comercial")
  financeiro = Sector.find_by!(slug: "financeiro")
  sac = Sector.find_by!(slug: "sac")

  faqs = FaqEntry.published.to_a
  articles = KnowledgeArticle.published.to_a

  60.times do
    days_ago = rand(0..30)
    started = (Time.current - days_ago.days - rand(0..1440).minutes)
    city, state = cities.sample
    name = names.sample
    resolution = resolutions_dist.sample

    sector = case resolution
    when "redirected" then [ comercial, financeiro, sac ].sample
    else nil
    end

    conv = Conversation.create!(
      session_token: SecureRandom.hex(16),
      beneficiary_name: name,
      location_city: city,
      location_state: state,
      started_at: started,
      ended_at: started + rand(1..15).minutes,
      resolution: resolution,
      sector: sector,
      user_satisfied: %w[faq knowledge].include?(resolution) ? [ true, true, true, false ].sample : nil
    )

    conv.messages.create!(role: "assistant",
      content: "Olá! Eu sou a Malu da Ficticiodonto. Como posso te ajudar hoje?",
      intent: "saudacao", created_at: started)

    case resolution
    when "faq"
      faq = faqs.sample
      conv.messages.create!(role: "user", content: faq.question.downcase, created_at: started + 30.seconds)
      conv.messages.create!(role: "assistant", content: faq.answer, intent: "faq", created_at: started + 90.seconds)
      conv.messages.create!(role: "user", content: "Sim, obrigado!", created_at: started + 4.minutes)
      conv.messages.create!(role: "assistant",
        content: "Que bom! Fico feliz em ter ajudado. Qualquer coisa, é só voltar a falar comigo. 💚",
        intent: "confirmacao", created_at: started + 4.5.minutes)
    when "knowledge"
      article = articles.sample
      conv.messages.create!(role: "user", content: "Tenho dúvida sobre #{article.title.downcase}", created_at: started + 30.seconds)
      conv.messages.create!(role: "assistant", content: article.summary, intent: "base_conhecimento", created_at: started + 90.seconds)
      conv.messages.create!(role: "user", content: "Resolveu, obrigada!", created_at: started + 4.minutes)
      conv.messages.create!(role: "assistant",
        content: "💚 Fico feliz! Cuide bem do seu sorriso.",
        intent: "confirmacao", created_at: started + 4.5.minutes)
    when "redirected"
      complaint = case sector.slug
      when "comercial" then "Quero contratar um plano familiar com 3 dependentes."
      when "financeiro" then "Não recebi o boleto deste mês, preciso da segunda via."
      when "sac" then "Quero registrar uma reclamação sobre o último atendimento."
      end
      conv.messages.create!(role: "user", content: complaint, created_at: started + 30.seconds)
      conv.messages.create!(role: "assistant",
        content: "Vou te encaminhar para o setor #{sector.name}: #{sector.contact_phone} · #{sector.contact_email}.",
        intent: sector.slug, sector: sector, created_at: started + 90.seconds)
    when "abandoned"
      conv.messages.create!(role: "user", content: "obrigada", created_at: started + 1.minute)
    end
  end

  puts "  ✅ #{Conversation.count} conversas (#{Message.count} mensagens)"
end

puts "🎉 Pronto! Acesse http://localhost:3000"
puts "   Admin: http://localhost:3000/admin (login: admin@ficticiodonto.coop.br)"
