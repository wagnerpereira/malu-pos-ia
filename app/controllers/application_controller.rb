class ApplicationController < ActionController::Base
  include Pundit::Authorization
  include Pagy::Backend

  allow_browser versions: :modern
  stale_when_importmap_changes
  protect_from_forgery with: :exception

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  helper_method :public_layout?

  private

  def user_not_authorized
    flash[:alert] = "Você não tem permissão para acessar essa área."
    redirect_to(request.referer || root_path)
  end

  def public_layout?
    self.class.module_parent_name != "Admin"
  end
end
