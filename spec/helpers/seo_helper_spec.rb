# frozen_string_literal: true

require "rails_helper"

RSpec.describe SeoHelper, type: :helper do
  describe "#localized_page_url_for" do
    it "omits locale param for the default locale" do
      I18n.with_locale(:"pt-BR") do
        expect(helper.localized_page_url_for(:root, :"pt-BR")).to eq("http://www.example.com/")
        expect(helper.localized_page_url_for(:terms_of_service, :"pt-BR")).to eq("http://www.example.com/terms")
      end
    end

    it "includes locale param for non-default locales" do
      I18n.with_locale(:en) do
        expect(helper.localized_page_url_for(:root, :en)).to eq("http://www.example.com/?locale=en")
        expect(helper.localized_page_url_for(:privacy_policy, :es)).to eq("http://www.example.com/privacy?locale=es")
      end
    end
  end

  describe "#hreflang_links_for" do
    it "includes all locales and x-default" do
      links = helper.hreflang_links_for(:root)

      expect(links.map { |link| link[:hreflang] }).to contain_exactly("pt-BR", "en", "es", "x-default")
      expect(links.find { |link| link[:hreflang] == "en" }[:href]).to eq("http://www.example.com/?locale=en")
    end
  end

  describe "#sitemap_entries" do
    it "lists public routes with hreflang alternates" do
      entries = helper.sitemap_entries

      expect(entries.map { |entry| entry[:loc] }).to contain_exactly(
        "http://www.example.com/",
        "http://www.example.com/terms",
        "http://www.example.com/privacy"
      )
      expect(entries.first[:alternates].size).to eq(4)
    end
  end
end
