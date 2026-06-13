# frozen_string_literal: true

require "rails_helper"

RSpec.describe "PWA endpoints", type: :request do
  describe "GET /manifest" do
    it "returns a web app manifest" do
      get manifest_path

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("application/manifest+json")

      body = JSON.parse(response.body)
      expect(body["name"]).to eq(I18n.t("app.name"))
      expect(body["display"]).to eq("standalone")
      expect(body["icons"].map { |icon| icon["sizes"] }).to include("192x192", "512x512")
    end
  end

  describe "GET /service-worker.js" do
    it "returns a service worker script" do
      get "/service-worker.js"

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to match(/javascript/)
      expect(response.body).to include("skipWaiting")
    end
  end

  describe "GET /" do
    it "links the manifest and loads the service worker registration" do
      get root_path

      expect(response.body).to include(%(href="#{manifest_path}"))
      expect(response.body).to include('rel="manifest"')
      expect(response.body).to include('serviceWorker.register("/service-worker.js")')
    end
  end
end
