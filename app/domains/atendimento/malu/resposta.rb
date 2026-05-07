module Atendimento
  module Malu
    class Resposta
      VALID_INTENTS = %w[saudacao faq base_conhecimento financeiro comercial sac despedida confirmacao indefinido].freeze
      ROUTE_INTENTS = %w[financeiro comercial sac].freeze

      attr_reader :intent, :reply, :redirect_to, :ask_resolution

      def initialize(intent:, reply:, redirect_to: nil, ask_resolution: false)
        @redirect_to = redirect_to.to_s.presence
        @intent = normalize_intent(intent)
        @reply = reply.to_s.strip.presence || "Desculpa, vou conferir e já te respondo."
        @ask_resolution = ask_resolution
      end

      def redirect?
        ROUTE_INTENTS.include?(redirect_to)
      end

      def sector
        return unless redirect?
        Sector.active.find_by(slug: redirect_to)
      end

      def self.from_json(raw)
        clean = raw.to_s.strip.gsub(/\A```(?:json)?\s*/, "").gsub(/\s*```\z/, "")
        payload = JSON.parse(clean)
        new(
          intent: payload["intent"],
          reply: payload["reply"],
          redirect_to: payload["redirect_to"],
          ask_resolution: payload["ask_resolution"] == true
        )
      rescue JSON::ParserError
        new(intent: "indefinido", reply: raw.to_s.strip.presence || "Pode me explicar de novo, por favor?")
      end

      private

      def normalize_intent(raw)
        return @redirect_to if ROUTE_INTENTS.include?(@redirect_to.to_s)
        normalized = raw.to_s.downcase.strip
        return normalized if VALID_INTENTS.include?(normalized)
        "indefinido"
      end
    end
  end
end
