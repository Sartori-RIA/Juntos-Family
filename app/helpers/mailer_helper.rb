# frozen_string_literal: true

module MailerHelper
  include AppLogoHelper
  MAILER_PRIMARY_COLOR = "#f59e0b"
  MAILER_PRIMARY_COLOR_DARK = "#d97706"
  MAILER_TEXT_COLOR = "#1c1917"
  MAILER_MUTED_COLOR = "#78716c"
  MAILER_BACKGROUND_COLOR = "#fafaf9"
  MAILER_SURFACE_COLOR = "#ffffff"

  def mailer_logo_url
    absolute_mailer_url(app_logo_png_path)
  end

  def mailer_app_url
    root_url.chomp("/")
  end

  def mailer_primary_color
    MAILER_PRIMARY_COLOR
  end

  def mailer_primary_color_dark
    MAILER_PRIMARY_COLOR_DARK
  end

  private

  def absolute_mailer_url(path)
    URI.join(root_url, path.delete_prefix("/")).to_s
  end
end
