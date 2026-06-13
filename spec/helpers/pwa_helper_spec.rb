# frozen_string_literal: true

require "rails_helper"

RSpec.describe PwaHelper, type: :helper do
  describe "#pwa_icon_path" do
    it "returns versioned paths for install icons" do
      expect(helper.pwa_icon_path(192)).to eq("/pwa/icon-192.png?v=#{AppLogoHelper::APP_LOGO_CACHE_VERSION}")
      expect(helper.pwa_icon_path(512)).to eq("/pwa/icon-512.png?v=#{AppLogoHelper::APP_LOGO_CACHE_VERSION}")
    end
  end

  describe "#pwa_manifest_icons" do
    it "includes required sizes with absolute URLs" do
      icons = helper.pwa_manifest_icons

      expect(icons.map { |icon| icon[:sizes] }).to include("192x192", "512x512")
      expect(icons.all? { |icon| icon[:src].start_with?("http://") }).to be(true)
    end
  end
end
