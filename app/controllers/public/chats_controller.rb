module Public
  class ChatsController < BaseController
    before_action :load_conversation

    def show
      if @conversation.messages.empty?
        Atendimento::Malu::Responder.new(
          conversation: @conversation,
          user_message: "[início]"
        ).call
      end
      @suggestions = quick_suggestions
    end

    def create
      message_content = params[:message].to_s.strip
      if message_content.blank?
        flash.now[:alert] = "Digite uma mensagem."
        return render :show, status: :unprocessable_entity
      end

      @beneficiary_name = params[:beneficiary_name].to_s.strip.presence
      if @beneficiary_name && @conversation.beneficiary_name.blank?
        @conversation.update(beneficiary_name: @beneficiary_name)
      end

      @resposta = Atendimento::Malu::Responder.new(
        conversation: @conversation,
        user_message: message_content
      ).call

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to chat_path }
      end
    end

    def close
      @conversation.close!(resolution: "abandoned") if @conversation.ended_at.blank?
      session.delete(:conversation_token)
      redirect_to root_path, notice: "Conversa encerrada. Obrigada pelo contato!"
    end

    private

    def load_conversation
      token = session[:conversation_token]
      @conversation = Conversation.find_by(session_token: token) if token.present?

      if @conversation.nil? || @conversation.ended_at.present?
        @conversation = Conversation.create!(
          location_city: location_city,
          location_state: location_state
        )
        session[:conversation_token] = @conversation.session_token
      end
    end

    def location_city
      ENV.fetch("DEFAULT_CITY", "Rio de Janeiro")
    end

    def location_state
      ENV.fetch("DEFAULT_STATE", "RJ")
    end

    def quick_suggestions
      [
        "Quais são os horários de atendimento?",
        "Quais são os planos disponíveis?",
        "Onde a Ficticiodonto atende?",
        "Quero falar com o financeiro",
        "Quero saber sobre carências"
      ]
    end
  end
end
