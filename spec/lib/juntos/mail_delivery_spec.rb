# frozen_string_literal: true

require "rails_helper"

RSpec.describe Juntos::MailDelivery do
  around do |example|
    original = ENV.to_h.slice("SMTP_ADDRESS", "RESEND_API_KEY", "SMTP_PORT", "SMTP_USERNAME", "SMTP_PASSWORD")
    example.run
    original.each { |key, value| value ? ENV[key] = value : ENV.delete(key) }
  end

  describe ".delivery_method" do
    it "returns :resend when RESEND_API_KEY is set" do
      ENV.delete("SMTP_ADDRESS")
      ENV["RESEND_API_KEY"] = "re_test_key"

      expect(described_class.delivery_method).to eq(:resend)
    end

    it "prefers explicit SMTP_ADDRESS over Resend" do
      ENV["SMTP_ADDRESS"] = "smtp.example.com"
      ENV["RESEND_API_KEY"] = "re_test_key"

      expect(described_class.delivery_method).to eq(:smtp)
    end

    it "returns nil when no mail provider is configured" do
      ENV.delete("SMTP_ADDRESS")
      ENV.delete("RESEND_API_KEY")

      expect(described_class.delivery_method).to be_nil
    end
  end

  describe ".configure!" do
    let(:config) do
      ActiveSupport::OrderedOptions.new.tap do |rails_config|
        rails_config.action_mailer = ActiveSupport::OrderedOptions.new
      end
    end

    it "configures Resend API delivery" do
      ENV.delete("SMTP_ADDRESS")
      ENV["RESEND_API_KEY"] = "re_test_key"

      described_class.configure!(config)

      expect(config.action_mailer.delivery_method).to eq(:resend)
      expect(Resend.api_key).to eq("re_test_key")
    end

    it "configures explicit SMTP delivery" do
      ENV["SMTP_ADDRESS"] = "smtp.example.com"
      ENV["SMTP_USERNAME"] = "user"
      ENV["SMTP_PASSWORD"] = "pass"

      described_class.configure!(config)

      expect(config.action_mailer.delivery_method).to eq(:smtp)
      expect(config.action_mailer.smtp_settings[:address]).to eq("smtp.example.com")
    end
  end
end
