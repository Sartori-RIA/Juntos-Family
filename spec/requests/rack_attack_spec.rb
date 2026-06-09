require "rails_helper"

RSpec.describe "Rack::Attack", type: :request do
  around do |example|
    original_cache = Rails.cache
    Rails.cache = ActiveSupport::Cache.lookup_store(:memory_store)
    Rack::Attack.enabled = true
    Rack::Attack.cache.store = Rails.cache
    Rack::Attack.reset!

    example.run
  ensure
    Rack::Attack.reset!
    Rack::Attack.enabled = false
    Rails.cache = original_cache
  end

  it "throttles repeated login attempts from the same IP" do
    10.times do
      post user_session_path, params: { user: { email: "unknown@example.com", password: "wrong" } }
    end

    post user_session_path, params: { user: { email: "unknown@example.com", password: "wrong" } }

    expect(response).to have_http_status(:too_many_requests)
    expect(response.body).to include(I18n.t("errors.rate_limit.exceeded"))
  end
end
