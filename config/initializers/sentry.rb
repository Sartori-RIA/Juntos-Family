if ENV["SENTRY_DSN"].present? && Rails.env.production?
  Sentry.init do |config|
    config.dsn = ENV["SENTRY_DSN"]
    config.enabled_environments = %w[production]
    config.breadcrumbs_logger = [ :active_support_logger, :http_logger ]
    config.send_default_pii = false
    config.traces_sample_rate = ENV.fetch("SENTRY_TRACES_SAMPLE_RATE", 0).to_f

    config.release = ENV["SENTRY_RELEASE"] if ENV["SENTRY_RELEASE"].present?

    config.excluded_exceptions += [
      "ActionController::RoutingError",
      "ActionController::InvalidAuthenticityToken"
    ]

    parameter_filter = ActiveSupport::ParameterFilter.new(Rails.application.config.filter_parameters)

    config.before_send = lambda do |event, _hint|
      if event.request&.data.is_a?(Hash)
        event.request.data = parameter_filter.filter(event.request.data)
      end

      event
    end
  end
end
