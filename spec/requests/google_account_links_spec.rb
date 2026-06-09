require "rails_helper"

RSpec.describe "Google account links", type: :request do
  let(:user) { create(:user, email: "link@example.com") }

  before do
    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_ID").and_return("test-client-id")
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_SECRET").and_return("test-client-secret")
    mock_google_oauth(email: user.email, uid: "link-uid")
    get user_google_oauth2_omniauth_callback_path
  end

  describe "GET /google_account_link/new" do
    it "renders the linking form" do
      get new_google_account_link_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("google_account_links.new.title"))
    end
  end

  describe "POST /google_account_link" do
    it "links Google and signs in with valid password" do
      expect {
        post google_account_link_path, params: { google_account_link: { password: "password123" } }
      }.to change(UserIdentity, :count).by(1)

      expect(response).to redirect_to(events_path)
    end

    it "rejects invalid password" do
      post google_account_link_path, params: { google_account_link: { password: "wrong" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(UserIdentity.count).to eq(0)
    end

    it "redirects when linking session expired" do
      travel_to 11.minutes.from_now do
        get new_google_account_link_path

        expect(response).to redirect_to(new_user_session_path)
        expect(flash[:alert]).to eq(I18n.t("google_account_links.new.session_expired"))
      end
    end
  end
end
