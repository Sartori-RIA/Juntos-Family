module LandingHelper
  def landing_steps
    t("landing.show.steps.items").keys.map do |key|
      t("landing.show.steps.items.#{key}").symbolize_keys.merge(key: key)
    end
  end

  def landing_audiences
    t("landing.show.audiences.items").keys.map do |key|
      t("landing.show.audiences.items.#{key}")
    end
  end

  def landing_highlights
    t("landing.show.highlights.items").keys.map do |key|
      t("landing.show.highlights.items.#{key}").symbolize_keys.merge(key: key)
    end
  end

  def landing_faq_items
    t("landing.show.faq.items").keys.map do |key|
      t("landing.show.faq.items.#{key}").symbolize_keys.merge(key: key)
    end
  end

  def locale_switch_links
    I18n.available_locales.map do |locale|
      {
        locale: locale,
        label: t("landing.footer.locales.#{locale.to_s.tr('-', '_')}"),
        url: root_url(locale: locale),
        current: I18n.locale == locale
      }
    end
  end
end
