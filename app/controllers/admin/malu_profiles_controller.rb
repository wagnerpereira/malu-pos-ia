module Admin
  class MaluProfilesController < BaseController
    before_action :load_profile

    def edit
      authorize @profile
      @full_prompt = build_full_prompt(@profile)
    end

    def update
      authorize @profile

      if @profile.update(profile_params)
        redirect_to edit_admin_malu_profile_path, notice: "Persona da Malu atualizada com sucesso."
      else
        @full_prompt = build_full_prompt(@profile)
        render :edit, status: :unprocessable_entity
      end
    end

    def restore_default
      authorize @profile, :update?
      @profile.restore_default_prompt!
      redirect_to edit_admin_malu_profile_path, notice: "Prompt restaurado para o padrão."
    end

    private

    def load_profile
      @profile = MaluProfile.current
    end

    def profile_params
      params.expect(malu_profile: [ :assistant_name, :system_prompt, :model, :temperature, :max_tokens ])
    end

    def build_full_prompt(profile)
      base = profile.system_prompt.to_s.strip
      knowledge = Atendimento::Malu::BaseDeConhecimento.new.to_prompt
      "#{base}\n\nCONTEXTO DA FICTICIODONTO:\n#{knowledge}"
    end
  end
end
