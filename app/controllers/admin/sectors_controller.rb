module Admin
  class SectorsController < BaseController
    before_action :load_sector, only: [ :show, :edit, :update, :destroy, :toggle_active ]

    def index
      @sectors = policy_scope(Sector).ordered
    end

    def show
      @recent_routings = @sector.conversations.recent.limit(10)
    end

    def new
      @sector = Sector.new(active: true)
      authorize @sector
    end

    def create
      @sector = Sector.new(sector_params)
      authorize @sector
      if @sector.save
        redirect_to admin_sector_path(@sector), notice: "Setor cadastrado."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @sector.update(sector_params)
        redirect_to admin_sector_path(@sector), notice: "Setor atualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @sector.update(active: false)
      redirect_to admin_sectors_path, notice: "Setor desativado."
    end

    def toggle_active
      @sector.update(active: !@sector.active)
      redirect_to admin_sectors_path, notice: "Setor #{@sector.active ? "ativado" : "desativado"}."
    end

    private

    def load_sector
      @sector = Sector.find(params[:id])
      authorize @sector
    end

    def sector_params
      params.expect(sector: [ :name, :slug, :description, :contact_email, :contact_phone, :business_hours, :keywords, :active ])
    end
  end
end
