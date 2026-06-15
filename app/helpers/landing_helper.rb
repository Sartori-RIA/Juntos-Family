module LandingHelper
  include AppLogoHelper
  include SeoHelper
  include SocialLinksHelper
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

  def landing_organization_structured_data
    {
      "@context" => "https://schema.org",
      "@type" => "Organization",
      "name" => t("app.name"),
      "url" => localized_page_url(:root),
      "logo" => URI.join(root_url, app_logo_png_path.delete_prefix("/")).to_s,
      "description" => t("app.meta_description"),
      "sameAs" => social_profile_urls
    }
  end

  def landing_faq_structured_data
    {
      "@context" => "https://schema.org",
      "@type" => "FAQPage",
      "mainEntity" => landing_faq_items.map do |item|
        {
          "@type" => "Question",
          "name" => item[:question],
          "acceptedAnswer" => {
            "@type" => "Answer",
            "text" => item[:answer]
          }
        }
      end
    }
  end

  def locale_switch_links
    I18n.available_locales.map do |locale|
      {
        locale: locale,
        label: locale_name(locale),
        url: localized_page_url_for(:root, locale),
        current: I18n.locale == locale
      }
    end
  end
end
