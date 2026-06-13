require "rails_helper"

RSpec.describe MetaTagsHelper, type: :helper do
  describe "#page_title" do
    it "returns app name by default" do
      expect(helper.page_title).to eq(I18n.t("app.name"))
    end

    it "includes content title when set" do
      helper.content_for(:title, "Evento")
      expect(helper.page_title).to eq("Evento · #{I18n.t('app.name')}")
    end
  end

  describe "#page_description" do
    it "returns default meta description" do
      expect(helper.page_description).to eq(I18n.t("app.meta_description"))
    end

    it "returns content description when set" do
      helper.content_for(:meta_description, "Landing copy")
      expect(helper.page_description).to eq("Landing copy")
    end
  end

  describe "#meta_tags" do
    it "renders description and open graph tags" do
      html = helper.meta_tags
      expect(html).to include('name="description"')
      expect(html).to include('property="og:title"')
      expect(html).to include('property="og:image"')
      expect(html).to include('name="twitter:card"')
      expect(html).to include('name="twitter:title"')
      expect(html).to include('name="twitter:description"')
    end

    it "renders canonical and og:url when canonical is set" do
      helper.content_for(:canonical_url, "https://example.com/terms")

      html = helper.meta_tags

      expect(html).to include('rel="canonical" href="https://example.com/terms"')
      expect(html).to include('property="og:url" content="https://example.com/terms"')
    end
  end
end
