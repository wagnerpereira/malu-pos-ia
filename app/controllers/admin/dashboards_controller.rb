module Admin
  class DashboardsController < BaseController
    def show
      authorize :dashboard, :show?

      @period = (params[:period] || "30").to_i.clamp(7, 365)
      since = @period.days.ago.beginning_of_day
      conversations = Conversation.where("started_at >= ?", since)

      @kpi = {
        total: conversations.count,
        resolved_faq: conversations.resolved_by_faq.count,
        resolved_knowledge: conversations.resolved_by_knowledge.count,
        redirected: conversations.redirected.count,
        ongoing: conversations.where(ended_at: nil).count,
        satisfied: conversations.where(user_satisfied: true).count
      }
      @resolution_rate = (@kpi[:total]).zero? ? 0 : ((@kpi[:resolved_faq] + @kpi[:resolved_knowledge]).to_f / @kpi[:total] * 100).round(1)

      @contacts_per_day = conversations.group_by_day(:started_at, last: @period, format: "%d/%m").count
      @resolution_breakdown = {
        "FAQ" => @kpi[:resolved_faq],
        "Base de conhecimento" => @kpi[:resolved_knowledge],
        "Encaminhado" => @kpi[:redirected],
        "Em andamento" => @kpi[:ongoing]
      }
      @sector_routing = conversations.where.not(sector_id: nil).group("sectors.name").joins(:sector).count
      @top_locations = conversations.where.not(location_city: nil).group(:location_city, :location_state).count.sort_by { |_, v| -v }.first(8)
      @recent_conversations = Conversation.recent.includes(:sector).limit(8)
    end
  end
end
