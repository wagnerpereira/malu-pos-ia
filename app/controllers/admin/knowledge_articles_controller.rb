module Admin
  class KnowledgeArticlesController < BaseController
    before_action :load_article, only: [ :show, :edit, :update, :destroy ]

    def index
      articles = policy_scope(KnowledgeArticle).ordered
      articles = articles.by_category(params[:category]) if params[:category].present?
      articles = articles.search(params[:q]) if params[:q].present?
      @pagy, @articles = pagy(articles, items: 12)
      @categories = KnowledgeArticle::CATEGORIES
    end

    def show
    end

    def new
      @article = KnowledgeArticle.new(category: KnowledgeArticle::CATEGORIES.first, published: true)
      authorize @article
    end

    def create
      @article = KnowledgeArticle.new(article_params)
      authorize @article
      if @article.save
        redirect_to admin_knowledge_article_path(@article), notice: "Artigo publicado."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @article.update(article_params)
        redirect_to admin_knowledge_article_path(@article), notice: "Artigo atualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @article.destroy
      redirect_to admin_knowledge_articles_path, notice: "Artigo removido."
    end

    private

    def load_article
      @article = KnowledgeArticle.find(params[:id])
      authorize @article
    end

    def article_params
      params.expect(knowledge_article: [ :title, :summary, :content, :category, :tags, :published ])
    end
  end
end
