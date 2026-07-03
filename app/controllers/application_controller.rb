class ApplicationController < ActionController::Base
  include CanCan::ControllerAdditions
  include AnalyticsRequestContext

  allow_browser versions: :modern

  stale_when_importmap_changes

  check_authorization unless: :authorization_exempt?

  before_action :set_locale
  before_action :redirect_redundant_locale_param

  rescue_from CanCan::AccessDenied do
    redirect_to authorization_denied_redirect_path, alert: t("errors.authorization.denied")
  end

  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :set_sentry_user_context, if: :sentry_reporting_enabled?
  before_action :track_user_activity, if: :user_signed_in?
  before_action :track_visit_analytics, unless: :skip_visit_analytics?

  protected

  def current_ability
    @current_ability ||= Ability.new(current_user, participant: @participant)
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[ name ])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[ name country_code preferred_locale ])
  end

  def after_sign_in_path_for(resource)
    sign_in_landing_path(resource)
  end

  def after_sign_up_path_for(resource)
    sign_in_landing_path(resource)
  end

  private

  def authorization_exempt?
    devise_controller? ||
      controller_path.in?(%w[users/omniauth_callbacks google_account_links pwa]) ||
      controller_name.in?(%w[landing errors legal seo])
  end

  def redirect_redundant_locale_param
    return unless request.get? && params[:locale].present?
    return unless match_locale(params[:locale]) == I18n.default_locale

    remaining_params = request.query_parameters.except("locale")
    target = remaining_params.empty? ? request.path : "#{request.path}?#{remaining_params.to_query}"

    redirect_to target, status: :moved_permanently
  end

  def set_locale
    if params[:locale].present?
      matched = match_locale(params[:locale])
      session[:locale] = matched if matched
    end

    I18n.locale = resolve_locale
  end

  def match_locale(value)
    I18n.available_locales.find { |locale| locale.to_s.casecmp?(value.to_s.tr("_", "-")) }
  end

  def resolve_locale
    if params[:locale].present?
      matched = match_locale(params[:locale])
      return matched if matched
    end

    if user_signed_in?
      user_locale = current_user.preferred_locale_symbol
      return user_locale if user_locale
    end

    session[:locale] || inferred_locale
  end

  def inferred_locale
    Locales::Resolver.new(
      accept_language: request.headers["Accept-Language"],
      country_code: analytics_country_code
    ).resolve
  end

  def authorization_denied_redirect_path
    user_signed_in? ? events_path : root_path
  end

  def sign_in_landing_path(user)
    return events_path if user.events.exists?
    return my_invites_path if user.invite_participations.exists?

    events_path
  end

  def sentry_reporting_enabled?
    Rails.env.production? && ENV["SENTRY_DSN"].present?
  end

  def set_sentry_user_context
    Sentry.set_user(user_signed_in? ? { id: current_user.id } : {})
  end

  def render_not_found
    render "errors/not_found", status: :not_found, layout: "error"
  end

  def track_user_activity
    return if current_user.last_seen_at&.> 15.minutes.ago

    current_user.update_column(:last_seen_at, Time.current)
  end

  def track_visit_analytics
    return unless request.get? || request.head?

    ahoy.authenticate(current_user) if user_signed_in?
    ahoy.track "$view", path: request.path, controller: controller_name, action: action_name
  rescue StandardError => e
    Rails.error.report(e)
  end

  def skip_visit_analytics?
    admin_request? || controller_path == "rails/health"
  end

  def admin_request?
    controller_path.start_with?("admin/")
  end
end
