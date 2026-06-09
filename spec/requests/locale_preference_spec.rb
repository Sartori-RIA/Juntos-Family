# frozen_string_literal: true

require "rails_helper"

RSpec.describe "User preferred locale", type: :request do
  let(:user) { users(:ana) }

  before do
    user.update!(preferred_locale: "en")
    sign_in_as user
  end

  it "renders the app in the account preferred locale" do
    get events_path

    expect(response.body).to include(I18n.t("events.index.title", locale: :en))
    expect(response.body).not_to include(I18n.t("events.index.title", locale: :"pt-BR"))
  end

  it "allows a one-off locale override via query param" do
    get events_path, params: { locale: "es" }

    expect(response.body).to include(I18n.t("events.index.title", locale: :es))
  end

  it "updates preferred locale from account settings" do
    patch user_registration_path, params: {
      user: {
        preferred_locale: "es",
        current_password: "password123"
      }
    }

    follow_redirect! if response.redirect?

    get events_path
    expect(response.body).to include(I18n.t("events.index.title", locale: :es))
  end
end
