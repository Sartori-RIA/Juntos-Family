require "uri"

module Wishlists
  class UrlSafetyValidator
    BLOCKED_SCHEMES = %w[javascript data file vbscript blob about].freeze
    BLOCKED_EXTENSIONS = %w[
      .sh .bash .bat .cmd .com .exe .msi .ps1 .vbs .js .jar
      .apk .app .deb .rpm .dmg .pkg .iso .img .scr .pif .cpl
      .php .asp .aspx .jsp .cgi
    ].freeze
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
      return reject(:blocked_host) if blocked_host?(uri.host)
      return reject(:blocked_extension) if blocked_extension?(uri.path)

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
      %w[http https].include?(uri.scheme&.downcase)
    end

    def blocked_host?(host)
      return true if host.blank?

      normalized = host.downcase
      return true if %w[localhost 0.0.0.0].include?(normalized)

      if (match = normalized.match(/\A(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})\z/))
        octets = match.captures.map(&:to_i)
        return true if octets == [ 127, 0, 0, 1 ]
        return true if octets[0] == 10
        return true if octets[0] == 172 && octets[1].between?(16, 31)
        return true if octets[0] == 192 && octets[1] == 168
        return true if octets[0] == 169 && octets[1] == 254
      end

      false
    end

    def blocked_extension?(path)
      return false if path.blank?

      extension = File.extname(path.split("/").last.to_s).downcase
      BLOCKED_EXTENSIONS.include?(extension)
    end
  end
end
