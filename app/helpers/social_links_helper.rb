# frozen_string_literal: true

module SocialLinksHelper
  SOCIAL_PROFILES = [
    { key: :instagram, icon: "instagram", url: "https://www.instagram.com/juntos.family.app/", label_key: "app.social.instagram" },
    { key: :x, icon: "x-twitter", url: "https://x.com/juntosfamily", label_key: "app.social.x" }
  ].freeze

  def social_profiles
    SOCIAL_PROFILES
  end

  def social_profile_urls
    SOCIAL_PROFILES.pluck(:url)
  end
end
