module Users
  class OmniauthCallbacksController < Devise::OmniauthCallbacksController
    include GoogleOauthLinkSession

    skip_before_action :verify_authenticity_token, only: %i[google_oauth2 google_calendar]

    def google_oauth2
      if user_signed_in?
        handle_signed_in_link
        return
      end

      result = Users::GoogleOauthCallback.call(auth: request.env["omniauth.auth"])

      if result.success?
        if result.user.created_at >= 10.seconds.ago
          PlatformAnalytics.track("user.registered", user: result.user, request: request)
          SendWelcomeEmailJob.perform_later(result.user.id)
        end
        sign_in_and_redirect result.user, event: :authentication
        return
      end

      if result.link_required?
        Rails.logger.info("[google_oauth] link_required user_id=#{result.user.id}")
        store_pending_google_oauth!(request.env["omniauth.auth"])
        redirect_to new_google_account_link_path
        return
      end

      Rails.logger.info("[google_oauth] failure error_key=#{result.error_key}")
      redirect_to new_user_session_path, alert: t("devise.omniauth_callbacks.#{result.error_key}")
    end

    def google_calendar
      unless user_signed_in?
        redirect_to new_user_session_path, alert: t("devise.omniauth_callbacks.failure")
        return
      end

      result = Users::GoogleCalendarAuthorizer.call(user: current_user, auth: request.env["omniauth.auth"])

      if result.success?
        redirect_to edit_user_registration_path, notice: t("devise.registrations.edit.calendar_authorized")
        return
      end

      Rails.logger.info("[google_calendar] authorize_failed user_id=#{current_user.id} error_key=#{result.error_key}")
      redirect_to edit_user_registration_path,
                  alert: t("devise.registrations.edit.calendar_errors.#{result.error_key}")
    end

    def failure
      redirect_to new_user_session_path, alert: t("devise.omniauth_callbacks.failure")
    end

    private

    def handle_signed_in_link
      result = Users::GoogleOauthLinkAccount.call(user: current_user, auth: request.env["omniauth.auth"])

      if result.success?
        redirect_to edit_user_registration_path, notice: t("devise.registrations.edit.google_linked")
        return
      end

      Rails.logger.info("[google_oauth] link_account user_id=#{current_user.id} error_key=#{result.error_key}")
      redirect_to edit_user_registration_path,
                  alert: t("devise.registrations.edit.google_link_errors.#{result.error_key}")
    end
  end
end
