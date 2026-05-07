module Admin
  class BaseController < ApplicationController
    layout "admin"

    before_action :authenticate_user!
    after_action :verify_authorized, unless: :pundit_skip?
    after_action :verify_policy_scoped, if: -> { action_name == "index" && !devise_controller? }

    helper_method :current_admin

    private

    def current_admin
      current_user
    end

    def pundit_skip?
      devise_controller? || action_name == "index"
    end
  end
end
