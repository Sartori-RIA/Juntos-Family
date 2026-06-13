# frozen_string_literal: true

require "rails_helper"

RSpec.describe "SEO endpoints", type: :request do
  describe "GET /robots.txt" do
    it "allows crawlers and points to the sitemap" do
      get "/robots.txt"

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("text/plain")
      expect(response.body).to include("User-agent: *")
      expect(response.body).to include("Allow: /")
      expect(response.body).to include("Sitemap: http://www.example.com/sitemap.xml")
    end
  end

  describe "GET /sitemap.xml" do
    it "lists public pages with hreflang alternates" do
      get "/sitemap.xml"

      expect(response).to have_http_status(:ok)
      expect(response.media_type).to eq("application/xml")
      expect(response.body).to include("<loc>http://www.example.com/</loc>")
      expect(response.body).to include("<loc>http://www.example.com/terms</loc>")
      expect(response.body).to include("<loc>http://www.example.com/privacy</loc>")
      expect(response.body).to include('hreflang="en"')
      expect(response.body).to include('hreflang="x-default"')
    end
  end
end
