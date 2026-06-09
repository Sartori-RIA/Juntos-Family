module Users
  class OmniauthCallbacksController < Devise::OmniauthCallbacksController
    skip_before_action :verify_authenticity_token, only: :google_oauth2

    def google_oauth2
      result = Users::GoogleOauthCallback.call(auth: request.env["omniauth.auth"])

      if result.success?
        if result.user.created_at >= 10.seconds.ago
          PlatformAnalytics.track("user.registered", user: result.user, request: request)
        end
        sign_in_and_redirect result.user, event: :authentication
        return
      end

      if result.link_required?
        store_pending_google_oauth!(request.env["omniauth.auth"])
        redirect_to new_google_account_link_path
        return
      end

      redirect_to new_user_session_path, alert: t("devise.omniauth_callbacks.#{result.error_key}")
    end

    def failure
      redirect_to new_user_session_path, alert: t("devise.omniauth_callbacks.failure")
    end

    private

    def store_pending_google_oauth!(auth)
      session[:google_oauth_link] = {
        "provider" => UserIdentity::GOOGLE_PROVIDER,
        "uid" => auth.uid.to_s,
        "email" => auth.info.email.to_s.strip.downcase
      }
    end
  end
end
