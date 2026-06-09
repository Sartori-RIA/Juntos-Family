# frozen_string_literal: true

return unless Rails.env.production?
return if ENV["SECRET_KEY_BASE_DUMMY"].present?

require "juntos/mail_delivery"

smtp_settings = Juntos::MailDelivery.smtp_settings
return unless smtp_settings

Rails.application.configure do
  config.action_mailer.delivery_method = :smtp
  config.action_mailer.smtp_settings = smtp_settings
end
