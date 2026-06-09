# frozen_string_literal: true

module Juntos
  module MailDelivery
    RESEND_SMTP = {
      address: "smtp.resend.com",
      port: 587,
      user_name: "resend",
      authentication: :plain,
      enable_starttls_auto: true
    }.freeze

    module_function

    def smtp_settings
      return explicit_smtp_settings if ENV["SMTP_ADDRESS"].present?
      return resend_smtp_settings if ENV["RESEND_API_KEY"].present?

      nil
    end

    def resend_smtp_settings
      RESEND_SMTP.merge(password: ENV.fetch("RESEND_API_KEY"))
    end

    def explicit_smtp_settings
      {
        address: ENV.fetch("SMTP_ADDRESS"),
        port: ENV.fetch("SMTP_PORT", 587).to_i,
        user_name: ENV["SMTP_USERNAME"],
        password: ENV["SMTP_PASSWORD"],
        authentication: ENV.fetch("SMTP_AUTHENTICATION", "plain").to_sym,
        enable_starttls_auto: ENV.fetch("SMTP_ENABLE_STARTTLS", "true") == "true"
      }
    end
  end
end
