# frozen_string_literal: true

require "rails_helper"

RSpec.describe Juntos::MailDelivery do
  describe ".smtp_settings" do
    around do |example|
      original = ENV.to_h.slice("SMTP_ADDRESS", "RESEND_API_KEY", "SMTP_PORT", "SMTP_USERNAME", "SMTP_PASSWORD")
      example.run
      original.each { |key, value| value ? ENV[key] = value : ENV.delete(key) }
    end

    it "returns Resend SMTP settings when RESEND_API_KEY is set" do
      ENV.delete("SMTP_ADDRESS")
      ENV["RESEND_API_KEY"] = "re_test_key"

      expect(described_class.smtp_settings).to include(
        address: "smtp.resend.com",
        port: 587,
        user_name: "resend",
        password: "re_test_key",
        authentication: :plain,
        enable_starttls_auto: true
      )
    end

    it "prefers explicit SMTP_ADDRESS over Resend" do
      ENV["SMTP_ADDRESS"] = "smtp.example.com"
      ENV["RESEND_API_KEY"] = "re_test_key"
      ENV["SMTP_USERNAME"] = "user"
      ENV["SMTP_PASSWORD"] = "pass"

      expect(described_class.smtp_settings[:address]).to eq("smtp.example.com")
    end

    it "returns nil when no mail provider is configured" do
      ENV.delete("SMTP_ADDRESS")
      ENV.delete("RESEND_API_KEY")

      expect(described_class.smtp_settings).to be_nil
    end
  end
end
