module Public
  class HomeController < BaseController
    def index
      @faq_count = FaqEntry.published.count
      @sectors = Sector.active.ordered
    end
  end
end
