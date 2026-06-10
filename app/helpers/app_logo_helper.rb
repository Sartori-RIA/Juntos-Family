# frozen_string_literal: true

module AppLogoHelper
  APP_LOGO_PATH = "/icon.png"
  APP_LOGO_SIZE = 120

  def app_logo_path
    APP_LOGO_PATH
  end

  def app_logo_image_tag(size: 40, **options)
    classes = [ "shrink-0", options.delete(:class) ].compact.join(" ")

    tag.img(
      src: app_logo_path,
      alt: t("app.name"),
      width: size,
      height: size,
      class: classes,
      **options
    )
  end
end
