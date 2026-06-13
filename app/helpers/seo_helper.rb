# frozen_string_literal: true

module SeoHelper
  PUBLIC_ROUTES = %i[root terms_of_service privacy_policy].freeze

  def localized_page_url(route_name)
    localized_page_url_for(route_name, I18n.locale)
  end

  def localized_page_url_for(route_name, locale)
    locale_param = locale.to_sym == I18n.default_locale ? nil : locale

    if locale_param
      public_send("#{route_name}_url", locale: locale_param)
    else
      public_send("#{route_name}_url")
    end
  end

  def hreflang_links_for(route_name)
    I18n.available_locales.map do |locale|
      {
        hreflang: locale.to_s.tr("_", "-"),
        href: localized_page_url_for(route_name, locale)
      }
    end + [ { hreflang: "x-default", href: localized_page_url_for(route_name, I18n.default_locale) } ]
  end

  def sitemap_entries
    PUBLIC_ROUTES.map do |route_name|
      {
        loc: localized_page_url_for(route_name, I18n.default_locale),
        alternates: hreflang_links_for(route_name)
      }
    end
  end

  def json_ld_tag(data)
    tag.script(JSON.generate(data).html_safe, type: "application/ld+json")
  end
end
