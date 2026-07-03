module Locales
  class Resolver
    PORTUGUESE_COUNTRY_CODES = %w[BR PT].freeze
    SPANISH_COUNTRY_CODES = %w[
      AR BO CL CO CR CU DO EC ES GQ GT HN MX NI PA PE PR PY SV UY VE
    ].freeze

    FALLBACK_LOCALE = :en

    def initialize(accept_language:, country_code: nil)
      @accept_language = accept_language.to_s
      @country_code = country_code.to_s.strip.upcase
    end

    def resolve
      locale_from_accept_language || locale_from_country_code || FALLBACK_LOCALE
    end

    private

    def locale_from_accept_language
      accept_language_tags.lazy.filter_map { |tag| locale_for_tag(tag) }.first
    end

    def accept_language_tags
      return [] if @accept_language.blank?

      @accept_language.split(",").map do |part|
        tag, quality = part.strip.split(";q=", 2)
        [ tag.strip, quality ? quality.to_f : 1.0 ]
      end.sort_by { |(_, quality)| -quality }.map(&:first)
    end

    def locale_for_tag(tag)
      base = tag.downcase.tr("_", "-").split("-", 2).first

      case base
      when "pt" then :"pt-BR"
      when "es" then :es
      when "en" then :en
      end
    end

    def locale_from_country_code
      return if @country_code.blank?

      if PORTUGUESE_COUNTRY_CODES.include?(@country_code)
        :"pt-BR"
      elsif SPANISH_COUNTRY_CODES.include?(@country_code)
        :es
      else
        :en
      end
    end
  end
end
