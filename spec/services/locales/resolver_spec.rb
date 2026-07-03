# frozen_string_literal: true

require "rails_helper"

RSpec.describe Locales::Resolver do
  describe "#resolve" do
    it "prefers Accept-Language over country code" do
      resolver = described_class.new(accept_language: "en-US,en;q=0.9", country_code: "UY")

      expect(resolver.resolve).to eq(:en)
    end

    it "maps Spanish browser tags to es" do
      resolver = described_class.new(accept_language: "es-UY,es;q=0.9,en;q=0.8")

      expect(resolver.resolve).to eq(:es)
    end

    it "maps Portuguese browser tags to pt-BR" do
      resolver = described_class.new(accept_language: "pt-BR,pt;q=0.9,en;q=0.8")

      expect(resolver.resolve).to eq(:"pt-BR")
    end

    it "maps Uruguay country code to es when Accept-Language is absent" do
      resolver = described_class.new(accept_language: "", country_code: "UY")

      expect(resolver.resolve).to eq(:es)
    end

    it "maps Brazil country code to pt-BR when Accept-Language is absent" do
      resolver = described_class.new(accept_language: "", country_code: "BR")

      expect(resolver.resolve).to eq(:"pt-BR")
    end

    it "falls back to English for unknown countries without Accept-Language" do
      resolver = described_class.new(accept_language: "", country_code: "US")

      expect(resolver.resolve).to eq(:en)
    end

    it "falls back to English when no signals are present" do
      resolver = described_class.new(accept_language: "", country_code: nil)

      expect(resolver.resolve).to eq(:en)
    end
  end
end
