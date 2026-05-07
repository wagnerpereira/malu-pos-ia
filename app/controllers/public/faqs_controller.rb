module Public
  class FaqsController < BaseController
    def index
      scope = FaqEntry.published.ordered
      scope = scope.by_category(params[:category]) if params[:category].present?
      scope = scope.search(params[:q]) if params[:q].present?

      @faqs = scope
      @categories = FaqEntry::CATEGORIES
      @selected_category = params[:category]
      @query = params[:q]
    end
  end
end
