class ApplicationMailer < ActionMailer::Base
  default from: -> { I18n.t("mailers.application.from") }
  layout "mailer"
end
