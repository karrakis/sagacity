module Users
  class OmniauthCallbacksController < Devise::OmniauthCallbacksController
    def google_oauth2
      handle_auth("Google")
    end

    def facebook
      handle_auth("Facebook")
    end

    def failure
      redirect_to root_path, alert: "Authentication failed: #{failure_message}"
    end

    private

    def handle_auth(provider_name)
      @user = User.from_omniauth(request.env["omniauth.auth"])

      if @user.persisted?
        sign_in_and_redirect @user, event: :authentication
        set_flash_message(:notice, :success, kind: provider_name) if is_navigational_format?
      else
        session["devise.omniauth_data"] = request.env["omniauth.auth"].except(:extra)
        redirect_to new_user_registration_url, alert: "Could not sign in with #{provider_name}."
      end
    end
  end
end
