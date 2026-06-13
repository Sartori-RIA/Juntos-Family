# frozen_string_literal: true

module PwaHelper
  PWA_THEME_COLOR = "#f59e0b"
  PWA_BACKGROUND_COLOR = "#fafaf9"
  PWA_ICON_SIZES = [ 192, 512 ].freeze

  def pwa_icon_path(size)
    "/pwa/icon-#{size}.png?v=#{AppLogoHelper::APP_LOGO_CACHE_VERSION}"
  end

  def pwa_icon_url(size)
    "#{root_url.chomp('/')}#{pwa_icon_path(size)}"
  end

  def pwa_manifest_icons
    icons = PWA_ICON_SIZES.map do |size|
      {
        src: pwa_icon_url(size),
        type: "image/png",
        sizes: "#{size}x#{size}",
        purpose: "any"
      }
    end

    icons << {
      src: pwa_icon_url(512),
      type: "image/png",
      sizes: "512x512",
      purpose: "maskable"
    }

    icons
  end
end
