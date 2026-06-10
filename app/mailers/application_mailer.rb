class ApplicationMailer < ActionMailer::Base
  helper MailerHelper

  default from: -> { ENV["MAIL_FROM"].presence || I18n.t("mailers.application.from") }
  layout "mailer"
end
