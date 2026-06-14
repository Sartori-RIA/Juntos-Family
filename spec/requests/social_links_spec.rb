# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Social links", type: :request do
  it "renders on legal pages" do
    get terms_of_service_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('href="https://www.instagram.com/juntos.family.app/"')
    expect(response.body).to include('href="https://x.com/juntosfamily"')
    expect(response.body).to include('class="fa-brands fa-instagram')
    expect(response.body).to include('class="fa-brands fa-x-twitter')
    expect(response.body).to include(I18n.t("app.social.instagram"))
  end
end
