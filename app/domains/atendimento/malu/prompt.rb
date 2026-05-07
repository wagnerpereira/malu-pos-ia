module Atendimento
  module Malu
    class Prompt
      def initialize(conversation:, user_message:, profile: MaluProfile.current)
        @conversation = conversation
        @user_message = user_message
        @profile = profile
      end

      def messages
        [
          { role: "system", content: system_prompt },
          *history,
          { role: "user", content: @user_message }
        ]
      end

      def system_prompt
        "#{@profile.system_prompt.to_s.strip}\n\nCONTEXTO DA FICTICIODONTO:\n#{BaseDeConhecimento.new.to_prompt}"
      end

      private

      def history
        @conversation.messages.last(8).map do |m|
          { role: m.role == "assistant" ? "assistant" : "user", content: m.content }
        end
      end
    end
  end
end
