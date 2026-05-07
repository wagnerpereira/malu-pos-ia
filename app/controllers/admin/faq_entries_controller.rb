module Admin
  class FaqEntriesController < BaseController
    before_action :load_faq, only: [ :show, :edit, :update, :destroy ]

    def index
      faqs = policy_scope(FaqEntry).ordered
      faqs = faqs.by_category(params[:category]) if params[:category].present?
      faqs = faqs.search(params[:q]) if params[:q].present?
      @pagy, @faqs = pagy(faqs, items: 20)
      @categories = FaqEntry::CATEGORIES
    end

    def show
    end

    def new
      @faq_entry = FaqEntry.new(category: FaqEntry::CATEGORIES.first, published: true)
      authorize @faq_entry
    end

    def create
      @faq_entry = FaqEntry.new(faq_params)
      authorize @faq_entry
      if @faq_entry.save
        redirect_to admin_faq_entry_path(@faq_entry), notice: "Pergunta criada com sucesso."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @faq_entry.update(faq_params)
        redirect_to admin_faq_entry_path(@faq_entry), notice: "Pergunta atualizada."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @faq_entry.destroy
      redirect_to admin_faq_entries_path, notice: "Pergunta removida."
    end

    private

    def load_faq
      @faq_entry = FaqEntry.find(params[:id])
      authorize @faq_entry
    end

    def faq_params
      params.expect(faq_entry: [ :question, :answer, :category, :position, :published ])
    end
  end
end
