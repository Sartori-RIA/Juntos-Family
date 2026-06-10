require "rails_helper"

RSpec.describe "Rack::Attack", type: :request do
  around do |example|
    Rack::Attack.enabled = true
    Rack::Attack.cache.store.clear

    example.run
  ensure
    Rack::Attack.enabled = false
    Rack::Attack.cache.store.clear
  end

  it "throttles repeated login attempts from the same IP" do
    expect(user_session_path).to eq("/users/sign_in")

    10.times do
      post user_session_path, params: { user: { email: "unknown@example.com", password: "wrong" } }
    end

    post user_session_path, params: { user: { email: "unknown@example.com", password: "wrong" } }

    expect(response).to have_http_status(:too_many_requests)
    expect(response.body).to include(I18n.t("errors.rate_limit.exceeded"))
  end
end
