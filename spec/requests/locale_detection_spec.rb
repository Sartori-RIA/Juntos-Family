# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Locale detection", type: :request do
  describe "guest visits" do
    it "renders Spanish for Uruguay browser language" do
      get root_path, headers: { "Accept-Language" => "es-UY,es;q=0.9" }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline", locale: :es))
    end

    it "renders Portuguese for Brazil browser language" do
      get root_path, headers: { "Accept-Language" => "pt-BR,pt;q=0.9" }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline", locale: :"pt-BR"))
    end

    it "renders Spanish from country code when browser language is missing" do
      get root_path, headers: { "CF-IPCountry" => "UY" }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline", locale: :es))
    end

    it "defaults to English without browser or country signals" do
      get root_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("landing.show.hero.headline", locale: :en))
    end

    it "keeps session locale override ahead of browser detection" do
      open_session do |sess|
        sess.get root_path, params: { locale: "pt-BR" }
        sess.get root_path, headers: { "Accept-Language" => "es-UY,es;q=0.9" }

        expect(sess.response.body).to include(I18n.t("landing.show.hero.headline", locale: :"pt-BR"))
      end
    end
  end
end
