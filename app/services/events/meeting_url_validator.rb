require "uri"

module Events
  class MeetingUrlValidator
    ALLOWED_HOSTS = [
      "meet.google.com",
      "zoom.us",
      "teams.microsoft.com",
      "teams.live.com"
    ].freeze

    BLOCKED_SCHEMES = Wishlists::UrlSafetyValidator::BLOCKED_SCHEMES
    MAX_LENGTH = 2048

    attr_reader :error_key

    def initialize(url)
      @url = url.to_s.strip
      @error_key = nil
    end

    def valid?
      return reject(:invalid) if @url.blank?
      return reject(:too_long) if @url.length > MAX_LENGTH

      uri = parse_uri
      return reject(:invalid) unless uri
      return reject(:blocked_scheme) unless allowed_scheme?(uri)
      return reject(:blocked_host) unless allowed_meeting_host?(uri.host)

      true
    end

    private

    def reject(key)
      @error_key = key
      false
    end

    def parse_uri
      URI.parse(@url)
    rescue URI::InvalidURIError
      nil
    end

    def allowed_scheme?(uri)
      uri.scheme&.casecmp?("https")
    end

    def allowed_meeting_host?(host)
      return false if host.blank?

      normalized = host.downcase
      ALLOWED_HOSTS.any? { |allowed| normalized == allowed || normalized.end_with?(".#{allowed}") }
    end
  end
end
