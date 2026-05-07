Rails.application.routes.draw do
  devise_for :users,
    controllers: {
      sessions: "users/sessions",
      magic_links: "users/magic_links"
    },
    path: "admin",
    path_names: {
      sign_in: "entrar",
      sign_out: "sair",
      magic_link: "magic-link"
    }

  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "public/home#index"

  scope module: :public do
    resource :chat, only: [ :show, :create ] do
      post "encerrar", to: "chats#close", as: :close
    end
    resources :faqs, only: [ :index ]
  end

  namespace :admin do
    root to: "dashboards#show"
    resource :dashboard, only: [ :show ]

    resource :malu_profile, only: [ :edit, :update ]
    patch "malu_profile/restore_default", to: "malu_profiles#restore_default", as: :restore_default_malu_profile

    resources :faq_entries
    resources :knowledge_articles
    resources :sectors do
      member do
        patch :toggle_active
      end
    end
    resources :conversations, only: [ :index, :show ]
  end
end
