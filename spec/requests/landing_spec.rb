require "rails_helper"

RSpec.describe "Landing", type: :request do
  describe "GET /" do
    it "renders the marketing landing for guests" do
      get root_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline"))
      expect(response.body).to include(I18n.t("landing.show.faq.title"))
      expect(response.body).to include('hreflang="pt-BR"')
      expect(response.body).to include("og-image.png")
      expect(response.body).to include('name="twitter:card" content="summary_large_image"')
      expect(response.body).to include('rel="canonical"')
      expect(response.body).to include('property="og:url"')
      expect(response.body).to include('type="application/ld+json"')
      expect(response.body).to include('"@type":"FAQPage"')
      expect(response.body).to include('"@type":"Organization"')
      expect(response.body).to include("instagram.com/juntos.family.app")
      expect(response.body).to include("x.com/juntosfamily")
    end

    it "redirects signed-in users to events" do
      user = create(:user)

      sign_in_as user
      get root_path

      expect(response).to redirect_to(events_path)
    end

    it "switches locale via query param" do
      get root_path, params: { locale: "en" }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline", locale: :en))
    end

    it "shows Google sign-in when OAuth is configured" do
      allow(ENV).to receive(:[]).and_call_original
      allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_ID").and_return("test-client-id")
      allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_SECRET").and_return("test-client-secret")

      get root_path

      expect(response.body).to include(I18n.t("devise.shared.continue_with_google"))
    end
  end
end
