class Ahoy::Store < Ahoy::DatabaseStore
  def track_visit(data)
    data[:country] = country_from_request if request
    data.delete(:ip)
    super
  end

  private

  def country_from_request
    code = request.headers["CF-IPCountry"].to_s.strip.upcase
    code.match?(/\A[A-Z]{2}\z/) ? code : nil
  end
end

Ahoy.api = false
Ahoy.geocode = false
Ahoy.mask_ips = true
