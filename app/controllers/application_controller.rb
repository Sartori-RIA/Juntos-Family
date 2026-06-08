class ApplicationController < ActionController::Base
  include CanCan::ControllerAdditions

  allow_browser versions: :modern

  stale_when_importmap_changes

  check_authorization unless: :authorization_exempt?

  rescue_from CanCan::AccessDenied do
    redirect_to authorization_denied_redirect_path, alert: t("errors.authorization.denied")
  end

  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def current_ability
    @current_ability ||= Ability.new(current_user, participant: @participant)
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[ name ])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[ name ])
  end

  def after_sign_in_path_for(_resource)
    events_path
  end

  def after_sign_up_path_for(_resource)
    events_path
  end

  private

  def authorization_exempt?
    devise_controller? || controller_name.in?(%w[home errors])
  end

  def authorization_denied_redirect_path
    user_signed_in? ? events_path : root_path
  end

  def render_not_found
    render "errors/not_found", status: :not_found, layout: "error"
  end
end
