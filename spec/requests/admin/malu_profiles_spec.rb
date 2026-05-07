require "rails_helper"

RSpec.describe "Admin::MaluProfiles", type: :request do
  let(:user) { User.create!(name: "Admin Teste", email: "teste@ficticiodonto.coop.br") }

  before { sign_in user }

  describe "GET /admin/malu_profile/edit" do
    it "carrega a tela de edição e cria o profile se não existir" do
      get "/admin/malu_profile/edit"
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Persona da Malu")
      expect(response.body).to include("Prompt da persona")
      expect(MaluProfile.count).to eq(1)
    end

    it "renderiza o preview com a base de conhecimento injetada" do
      FaqEntry.create!(question: "Q?", answer: "A.", category: "Atendimento", position: 1)
      get "/admin/malu_profile/edit"
      expect(response.body).to include("CONTEXTO DA FICTICIODONTO")
    end
  end

  describe "PATCH /admin/malu_profile" do
    it "atualiza o prompt e os parâmetros" do
      profile = MaluProfile.current

      patch "/admin/malu_profile", params: {
        malu_profile: {
          assistant_name: "Malu Editada",
          temperature: "0.6",
          max_tokens: "800",
          system_prompt: "Novo prompt customizado."
        }
      }

      expect(response).to redirect_to(edit_admin_malu_profile_path)
      profile.reload
      expect(profile.assistant_name).to eq("Malu Editada")
      expect(profile.temperature).to eq(0.6)
      expect(profile.max_tokens).to eq(800)
      expect(profile.system_prompt).to eq("Novo prompt customizado.")
    end

    it "rejeita prompt vazio" do
      patch "/admin/malu_profile", params: { malu_profile: { system_prompt: "" } }
      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "PATCH /admin/malu_profile/restore_default" do
    it "restaura o prompt padrão" do
      profile = MaluProfile.current
      profile.update!(system_prompt: "prompt qualquer")

      patch "/admin/malu_profile/restore_default"

      expect(response).to redirect_to(edit_admin_malu_profile_path)
      expect(profile.reload.system_prompt).to eq(MaluProfile::DEFAULT_PROMPT)
    end
  end

  describe "without authentication" do
    it "redirects ao login" do
      sign_out user
      get "/admin/malu_profile/edit"
      expect(response).to redirect_to(new_user_session_path)
    end
  end
end
