# frozen_string_literal: true

module Juntos
  module MailDelivery
    module_function

    def configured?
      delivery_method.present?
    end

    def delivery_method
      return :smtp if ENV["SMTP_ADDRESS"].present?
      return :resend if ENV["RESEND_API_KEY"].present?

      nil
    end

    def configure!(config)
      case delivery_method
      when :smtp
        config.action_mailer.delivery_method = :smtp
        config.action_mailer.smtp_settings = explicit_smtp_settings
      when :resend
        require "resend"
        Resend.api_key = ENV.fetch("RESEND_API_KEY")
        config.action_mailer.delivery_method = :resend
      end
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
