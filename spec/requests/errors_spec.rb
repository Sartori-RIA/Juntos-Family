require "rails_helper"

RSpec.describe "Error pages", type: :request do
  it "renders a friendly 404 page" do
    get "/404"

    expect(response).to have_http_status(:not_found)
    expect(response.body).to include(I18n.t("errors.pages.not_found.title"))
    expect(response.body).to include(I18n.t("errors.pages.not_found.code"))
  end

  it "renders a friendly 422 page" do
    get "/422"

    expect(response).to have_http_status(:unprocessable_content)
    expect(response.body).to include(I18n.t("errors.pages.unprocessable_entity.title"))
  end

  it "renders a friendly 500 page" do
    get "/500"

    expect(response).to have_http_status(:internal_server_error)
    expect(response.body).to include(I18n.t("errors.pages.internal_server_error.title"))
  end

  it "renders a friendly page for unknown routes in production mode" do
    env_config = Rails.application.env_config

    begin
      env_config["action_dispatch.show_exceptions"] = :all
      env_config["action_dispatch.show_detailed_exceptions"] = false

      get "/this-page-does-not-exist"

      expect(response).to have_http_status(:not_found)
      expect(response.body).to include(I18n.t("errors.pages.not_found.title"))
    ensure
      env_config.delete("action_dispatch.show_exceptions")
      env_config.delete("action_dispatch.show_detailed_exceptions")
    end
  end
end
