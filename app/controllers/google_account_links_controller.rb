class GoogleAccountLinksController < ApplicationController
  include GoogleOauthLinkSession

  def new
    @pending = pending_google_oauth
    return redirect_to(new_user_session_path, alert: t(".session_expired")) if @pending.blank?

    @user = User.find_by(email: @pending["email"])
    return redirect_to(new_user_session_path, alert: t(".session_expired")) if @user.blank?
  end

  def create
    @pending = pending_google_oauth
    return redirect_to(new_user_session_path, alert: t(".session_expired")) if @pending.blank?

    @user = User.find_by(email: @pending["email"])
    return redirect_to(new_user_session_path, alert: t(".session_expired")) if @user.blank?

    unless @user.valid_password?(link_params[:password])
      flash.now[:alert] = t(".invalid_password")
      return render :new, status: :unprocessable_content
    end

    if @user.user_identities.exists?(provider: UserIdentity::GOOGLE_PROVIDER)
      clear_pending_google_oauth!
      sign_in_and_redirect @user, event: :authentication
      return
    end

    begin
      Users::GoogleOauthLinker.call(user: @user, pending: @pending.symbolize_keys)
    rescue ActiveRecord::RecordInvalid, ActiveRecord::RecordNotUnique
      flash.now[:alert] = t(".link_failed")
      return render :new, status: :unprocessable_content
    end

    clear_pending_google_oauth!
    sign_in_and_redirect @user, event: :authentication
  end

  private

  def link_params
    params.expect(google_account_link: [ :password ])
  end
end
