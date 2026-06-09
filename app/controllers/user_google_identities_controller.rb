class UserGoogleIdentitiesController < ApplicationController
  before_action :authenticate_user!

  def destroy
    authorize! :update, current_user

    identity = current_user.user_identities.find_by(provider: UserIdentity::GOOGLE_PROVIDER)

    if identity.blank?
      redirect_to edit_user_registration_path, alert: t(".not_linked")
      return
    end

    if current_user.oauth_only?
      redirect_to edit_user_registration_path, alert: t(".oauth_only")
      return
    end

    current_user.google_calendar_credential&.destroy!
    identity.destroy!
    redirect_to edit_user_registration_path, notice: t(".unlinked")
  end
end
