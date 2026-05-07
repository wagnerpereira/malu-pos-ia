module Atendimento
  module Malu
    class Fallback
      ROUTE_KEYWORDS = {
        "financeiro" => %w[financeiro boleto cobranca cobrança fatura mensalidade pagamento debito débito segunda via 2 via parcela atraso renegociar renegociação],
        "comercial"  => %w[comercial contratar comprar adesao adesão venda vender preco preço orcamento orçamento desconto plano valor valores assinar],
        "sac"        => %w[sac reclamacao reclamação atendente humano ouvidoria insatisfeito problema reclamar falar com atendente]
      }.freeze

      GREETINGS = %w[oi olá ola hey hi hello opa eai bom dia boa tarde boa noite tudo bem].freeze

      def initialize(conversation:, user_message:)
        @conversation = conversation
        @user_message = user_message.to_s.downcase.strip
      end

      def call
        return saudacao if first_message?
        return confirmacao_resolucao if confirma_resolucao?
        return despedida_response if despedida?
        return saudacao_reentrante if greeting_only?

        match_redirect = ROUTE_KEYWORDS.find { |_slug, words| words.any? { |w| word_match?(w) } }
        if match_redirect
          return redirect(match_redirect.first)
        end

        faq = match_faq
        return faq_response(faq) if faq

        article = match_article
        return article_response(article) if article

        Resposta.new(
          intent: "indefinido",
          reply: "Hmm, ainda não encontrei essa resposta na minha base. 🤔\n\nVocê pode tentar reformular ou me dizer com qual dos nossos setores você gostaria de falar:\n\n• 💼 *Comercial* — contratar plano, valores, descontos\n• 💰 *Financeiro* — boleto, mensalidade, segunda via\n• 🎧 *SAC* — reclamações, ouvidoria, atendente humano",
          ask_resolution: false
        )
      end

      private

      def first_message?
        @conversation.messages.from_user.count <= 1
      end

      def saudacao
        Resposta.new(
          intent: "saudacao",
          reply: "Oi! Eu sou a Malu, assistente virtual da Ficticiodonto. 🦷\n\nPosso te ajudar com dúvidas sobre planos, horários, locais de atendimento, carências e muito mais.\n\nMe conta: como posso te ajudar hoje?",
          ask_resolution: false
        )
      end

      def saudacao_reentrante
        Resposta.new(
          intent: "saudacao",
          reply: "Oi de novo! 💚 Sobre o que você quer falar?\n\nAlguns assuntos comuns:\n• Quais são os horários de atendimento?\n• Quais os valores dos planos?\n• Como funcionam as carências?\n• Falar com Financeiro, Comercial ou SAC.",
          ask_resolution: false
        )
      end

      def greeting_only?
        return false if @user_message.length > 20
        words = @user_message.scan(/\p{Word}+/)
        return false if words.empty?
        words.all? { |w| GREETINGS.include?(w) || w.length <= 2 }
      end

      def confirma_resolucao?
        @user_message.match?(/\b(sim|resolvido|resolveu|obrigad|valeu|tudo certo|ja foi|já foi|perfeito)\b/) &&
          @conversation.messages.from_malu.last&.content&.include?("resolvida")
      end

      def confirmacao_resolucao
        Resposta.new(
          intent: "confirmacao",
          reply: "Que bom! Fico feliz em ter ajudado. 💚 Se precisar de qualquer outra coisa, é só voltar a falar comigo. Tenha um ótimo dia!",
          ask_resolution: false
        )
      end

      def despedida?
        @user_message.match?(/\b(tchau|até|ate logo|encerrar|finalizar)\b/)
      end

      def despedida_response
        Resposta.new(
          intent: "despedida",
          reply: "Foi um prazer te atender! Se precisar, é só chamar a Malu de novo. Cuide bem do seu sorriso! 🦷✨",
          ask_resolution: false
        )
      end

      def match_faq
        FaqEntry.published.find do |faq|
          tokens(faq.question).any? { |t| word_match?(t) } ||
            tokens(faq.category.to_s).any? { |t| word_match?(t) }
        end
      end

      def faq_response(faq)
        Resposta.new(
          intent: "faq",
          reply: "#{faq.answer}\n\nA sua dúvida foi resolvida?",
          ask_resolution: true
        )
      end

      def match_article
        KnowledgeArticle.published.find do |article|
          tokens(article.title).any? { |t| word_match?(t) } ||
            article.tag_list.map(&:downcase).any? { |t| word_match?(t) }
        end
      end

      def article_response(article)
        Resposta.new(
          intent: "base_conhecimento",
          reply: "Encontrei isso aqui que pode te ajudar:\n\n*#{article.title}*\n\n#{article.summary || article.content.truncate(500)}\n\nA sua dúvida foi resolvida?",
          ask_resolution: true
        )
      end

      def redirect(slug)
        sector = Sector.active.find_by(slug: slug)
        if sector
          Resposta.new(
            intent: slug,
            reply: "Pra resolver isso direitinho, o melhor caminho é falar com nosso setor *#{sector.name}*.\n\n📞 #{sector.contact_phone}\n📧 #{sector.contact_email}\n🕒 #{sector.business_hours}\n\nQuer que eu já encaminhe o seu contato pra eles?",
            redirect_to: slug,
            ask_resolution: false
          )
        else
          Resposta.new(intent: "indefinido", reply: "Vou te encaminhar para o atendimento especializado. Um momento, por favor.")
        end
      end

      def word_match?(needle)
        return false if needle.blank?
        @user_message.include?(needle.downcase)
      end

      def tokens(text)
        text.to_s.downcase.scan(/\p{Word}+/).reject { |w| w.length < 4 }
      end
    end
  end
end
