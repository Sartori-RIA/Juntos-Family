module AnalyticsRequestContext
  extend ActiveSupport::Concern

  def analytics_country_code
    @analytics_country_code ||= begin
      header = request.headers["CF-IPCountry"].to_s.strip.upcase
      return header if header.match?(/\A[A-Z]{2}\z/)

      code = current_user&.country_code.to_s.strip.upcase
      code.match?(/\A[A-Z]{2}\z/) ? code : nil
    end
  end

  def analytics_locale
    I18n.locale.to_s
  end
end
