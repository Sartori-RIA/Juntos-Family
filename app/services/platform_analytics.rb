class PlatformAnalytics
  class << self
    def track(name, user: nil, request: nil, **properties)
      return if disabled?

      context = request_context(request)
      PlatformEvent.create!(
        name: name.to_s,
        user: user,
        country_code: properties.delete(:country_code) || context[:country_code],
        locale: properties.delete(:locale) || context[:locale],
        properties: properties.compact,
        occurred_at: Time.current
      )
    end

    def disabled?
      Rails.env.test? && !Rails.application.config.x.platform_analytics_enabled_in_test
    end

    private

    def request_context(request)
      return {} unless request

      controller = request.controller_instance
      return {} unless controller.respond_to?(:analytics_country_code)

      {
        country_code: controller.analytics_country_code,
        locale: controller.analytics_locale
      }
    end
  end
end
