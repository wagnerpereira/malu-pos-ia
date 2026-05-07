module Users
  class SessionsController < Devise::Passwordless::SessionsController
    layout "auth"

    def create
      if smtp_disabled?
        return demo_mode_redirect
      end
      super
    end

    private

    def smtp_disabled?
      Rails.env.production? && ENV["SMTP_USERNAME"].blank?
    end

    def demo_mode_redirect
      email = params.dig(:user, :email).to_s.downcase.strip
      user = User.find_by(email: email)

      if user
        token = user.encode_passwordless_token
        magic_url = user_magic_link_url(user: { email: user.email, token: token })
        flash[:demo_magic_link] = magic_url
        redirect_to new_user_session_path
      else
        flash[:alert] = "Não encontramos uma conta com esse email."
        redirect_to new_user_session_path
      end
    end
  end
end
