# frozen_string_literal: true

return unless Rails.env.production?
return if ENV["SECRET_KEY_BASE_DUMMY"].present?

require "juntos/mail_delivery"
return unless Juntos::MailDelivery.configured?

Rails.application.configure do
  Juntos::MailDelivery.configure!(config)
end
