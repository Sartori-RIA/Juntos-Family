require "rails_helper"

RSpec.describe Wishlists::UrlSafetyValidator do
  subject(:validator) { described_class.new(url) }

  describe "valid URLs" do
    let(:url) { "https://www.amazon.com.br/dp/B123" }

    it { expect(validator).to be_valid }
  end

  describe "invalid URLs" do
    context "with javascript scheme" do
      let(:url) { "javascript:alert(1)" }

      it "rejects blocked scheme" do
        expect(validator).not_to be_valid
        expect(validator.error_key).to eq(:blocked_scheme)
      end
    end

    context "with localhost" do
      let(:url) { "https://localhost/product" }

      it "rejects blocked host" do
        expect(validator).not_to be_valid
        expect(validator.error_key).to eq(:blocked_host)
      end
    end

    context "with executable extension" do
      let(:url) { "https://evil.example.com/malware.exe" }

      it "rejects blocked extension" do
        expect(validator).not_to be_valid
        expect(validator.error_key).to eq(:blocked_extension)
      end
    end
  end
end
