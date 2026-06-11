# frozen_string_literal: true

module AppLogoHelper
  APP_LOGO_PNG_PATH = "/icon.png"
  APP_LOGO_SVG_PATH = "/icon.svg"
  APP_LOGO_SIZE = 120
  # Bump when replacing public/icon.png or public/icon.svg (busts long-lived browser cache).
  APP_LOGO_CACHE_VERSION = "2"

  def app_logo_png_path
    "#{APP_LOGO_PNG_PATH}?v=#{APP_LOGO_CACHE_VERSION}"
  end

  def app_logo_svg_path
    "#{APP_LOGO_SVG_PATH}?v=#{APP_LOGO_CACHE_VERSION}"
  end

  # SVG in UI (scales cleanly); PNG for mailers, PWA and OAuth uploads.
  def app_logo_path(format: :svg)
    format == :png ? app_logo_png_path : app_logo_svg_path
  end

  def app_logo_image_tag(size: 40, format: :svg, **options)
    classes = [ "shrink-0", options.delete(:class) ].compact.join(" ")

    tag.img(
      src: app_logo_path(format: format),
      alt: t("app.name"),
      width: size,
      height: size,
      class: classes,
      **options
    )
  end
end
