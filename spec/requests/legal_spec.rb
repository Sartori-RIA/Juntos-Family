# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Legal pages", type: :request do
  describe "GET /privacy" do
    it "renders the privacy policy" do
      get privacy_policy_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("legal.privacy.title"))
    end

    it "is accessible without signing in" do
      get privacy_policy_path

      expect(response).to have_http_status(:ok)
    end

    it "renders in English when locale param is set" do
      get privacy_policy_path(locale: "en")

      expect(response.body).to include(I18n.t("legal.privacy.title", locale: :en))
    end
  end

  describe "GET /terms" do
    it "renders the terms of use" do
      get terms_of_service_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("legal.terms.title"))
    end

    it "is accessible without signing in" do
      get terms_of_service_path

      expect(response).to have_http_status(:ok)
    end

    it "renders in English when locale param is set" do
      get terms_of_service_path(locale: "en")

      expect(response.body).to include(I18n.t("legal.terms.title", locale: :en))
    end
  end
end
