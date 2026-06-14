# frozen_string_literal: true

require "rails_helper"

RSpec.describe SocialLinksHelper, type: :helper do
  describe "#social_profiles" do
    it "lists Instagram and X with public URLs" do
      expect(helper.social_profiles).to contain_exactly(
        hash_including(key: :instagram, icon: "instagram", url: "https://www.instagram.com/juntos.family.app/"),
        hash_including(key: :x, icon: "x-twitter", url: "https://x.com/juntosfamily")
      )
    end
  end

  describe "#social_profile_urls" do
    it "returns profile URLs for structured data" do
      expect(helper.social_profile_urls).to contain_exactly(
        "https://www.instagram.com/juntos.family.app/",
        "https://x.com/juntosfamily"
      )
    end
  end
end
