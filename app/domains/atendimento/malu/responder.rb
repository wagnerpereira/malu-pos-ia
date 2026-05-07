module Atendimento
  module Malu
    class Responder
      def initialize(conversation:, user_message:, client: ::OpenRouter::Client.new)
        @conversation = conversation
        @user_message = user_message
        @client = client
      end

      def call
        @conversation.add_message!(role: "user", content: @user_message)
        resposta = ai_response || fallback_response

        sector = resposta.sector
        @conversation.add_message!(
          role: "assistant",
          content: resposta.reply,
          intent: resposta.intent,
          sector: sector
        )

        @conversation.update!(sector: sector) if sector

        case resposta.intent
        when "confirmacao"
          @conversation.close!(resolution: previous_resolution || "faq", satisfied: true)
        when "despedida"
          @conversation.close!(resolution: previous_resolution || "abandoned")
        when "financeiro", "comercial", "sac"
          @conversation.update!(sector: sector) if sector
        end

        resposta
      end

      private

      def ai_response
        return unless ::OpenRouter::Config.configured?
        profile = MaluProfile.current
        prompt = Prompt.new(conversation: @conversation, user_message: @user_message, profile: profile)
        raw = @client.chat(
          messages: prompt.messages,
          model: profile.effective_model,
          temperature: profile.temperature.to_f,
          max_tokens: profile.max_tokens,
          json_mode: true
        )
        Rails.logger.info("[Malu] OpenRouter (#{profile.effective_model}) respondeu (#{raw.length} chars)")
        Resposta.from_json(raw)
      rescue ::OpenRouter::Client::Error => e
        Rails.logger.warn("[Malu] OpenRouter falhou: #{e.message}. Usando fallback.")
        nil
      end

      def fallback_response
        Fallback.new(conversation: @conversation, user_message: @user_message).call
      end

      def previous_resolution
        last = @conversation.messages.from_malu.where.not(intent: %w[saudacao indefinido confirmacao despedida]).last
        case last&.intent
        when "faq" then "faq"
        when "base_conhecimento" then "knowledge"
        when "financeiro", "comercial", "sac" then "redirected"
        end
      end
    end
  end
end
