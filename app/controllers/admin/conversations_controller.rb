module Admin
  class ConversationsController < BaseController
    def index
      scope = policy_scope(Conversation).recent.includes(:sector)
      scope = scope.where(resolution: params[:resolution]) if params[:resolution].present?
      scope = scope.where(sector_id: params[:sector_id]) if params[:sector_id].present?

      if params[:q].present?
        pattern = "%#{params[:q].downcase}%"
        scope = scope
          .left_joins(:messages)
          .where("LOWER(conversations.beneficiary_name) LIKE :p OR LOWER(messages.content) LIKE :p", p: pattern)
          .distinct
      end

      @pagy, @conversations = pagy(scope, items: 20)
      @resolutions = Conversation::RESOLUTIONS
      @sectors = Sector.ordered
    end

    def show
      @conversation = Conversation.includes(:sector, messages: :sector).find(params[:id])
      authorize @conversation
    end
  end
end
