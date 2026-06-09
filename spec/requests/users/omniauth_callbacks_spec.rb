require "rails_helper"

RSpec.describe "Google OAuth", type: :request do
  before do
    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_ID").and_return("test-client-id")
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_SECRET").and_return("test-client-secret")
  end

  describe "GET /users/auth/google_oauth2/callback" do
    it "creates a user and signs in" do
      mock_google_oauth(email: "oauth-new@example.com", uid: "oauth-1")

      expect {
        get user_google_oauth2_omniauth_callback_path
      }.to change(User, :count).by(1)

      expect(response).to redirect_to(events_path)
    end

    it "redirects to link flow when email already exists" do
      create(:user, email: "existing@example.com")
      mock_google_oauth(email: "existing@example.com", uid: "oauth-2")

      get user_google_oauth2_omniauth_callback_path

      expect(response).to redirect_to(new_google_account_link_path)
    end

    it "rejects unverified email" do
      mock_google_oauth(email: "bad@example.com", verified: false)

      get user_google_oauth2_omniauth_callback_path

      expect(response).to redirect_to(new_user_session_path)
      expect(flash[:alert]).to eq(I18n.t("devise.omniauth_callbacks.email_not_verified"))
    end

    it "links Google when user is already signed in" do
      user = create(:user, email: "maria@example.com")
      sign_in user
      mock_google_oauth(email: "maria@example.com", uid: "proactive-uid")

      expect {
        get user_google_oauth2_omniauth_callback_path
      }.to change(UserIdentity, :count).by(1)

      expect(response).to redirect_to(edit_user_registration_path)
      expect(flash[:notice]).to eq(I18n.t("devise.registrations.edit.google_linked"))
    end

    it "rejects proactive link when emails differ" do
      user = create(:user, email: "maria@example.com")
      sign_in user
      mock_google_oauth(email: "other@example.com", uid: "proactive-uid")

      get user_google_oauth2_omniauth_callback_path

      expect(response).to redirect_to(edit_user_registration_path)
      expect(flash[:alert]).to eq(I18n.t("devise.registrations.edit.google_link_errors.email_mismatch"))
    end
  end
end
