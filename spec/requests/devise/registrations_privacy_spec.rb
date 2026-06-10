# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Devise registrations legal links", type: :request do
  it "shows links to terms and privacy policy on the account page" do
    user = create(:user)

    sign_in user
    get edit_user_registration_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(terms_of_service_path)
    expect(response.body).to include(privacy_policy_path)
    expect(response.body).to include(I18n.t("legal.terms.link"))
    expect(response.body).to include(I18n.t("legal.privacy.link"))
  end
end
