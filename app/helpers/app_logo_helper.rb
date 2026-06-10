# frozen_string_literal: true

module AppLogoHelper
  APP_LOGO_PNG_PATH = "/icon.png"
  APP_LOGO_SVG_PATH = "/icon.svg"
  APP_LOGO_SIZE = 120

  def app_logo_png_path
    APP_LOGO_PNG_PATH
  end

  def app_logo_svg_path
    APP_LOGO_SVG_PATH
  end

  # PNG for email, PWA, OAuth and social previews; SVG elsewhere (transparent, scales cleanly).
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
