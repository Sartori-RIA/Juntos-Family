class GoogleAccountLinksController < ApplicationController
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
      session.delete(:google_oauth_link)
      sign_in_and_redirect @user, event: :authentication
      return
    end

    Users::GoogleOauthLinker.call(user: @user, pending: @pending.symbolize_keys)
    session.delete(:google_oauth_link)
    sign_in_and_redirect @user, event: :authentication
  end

  private

  def pending_google_oauth
    session[:google_oauth_link].presence
  end

  def link_params
    params.expect(google_account_link: [ :password ])
  end
end
