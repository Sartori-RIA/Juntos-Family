# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Google Calendar authorization", type: :request do
  before do
    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_ID").and_return("test-client-id")
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_SECRET").and_return("test-client-secret")
  end

  describe "GET /users/auth/google_calendar/callback" do
    it "stores calendar credentials for a signed-in user with Google linked" do
      user = create(:user)
      create(:user_identity, user: user, email: user.email, uid: "uid-1")
      mock_google_calendar_oauth(email: user.email)
      sign_in user

      expect {
        get user_google_calendar_omniauth_callback_path
      }.to change(GoogleCalendarCredential, :count).by(1)

      expect(response).to redirect_to(edit_user_registration_path)
      expect(user.reload.google_calendar_authorized?).to be(true)
    end
  end

  describe "DELETE /google_calendar_authorization" do
    it "revokes calendar credentials" do
      user = create(:user)
      create(:user_identity, user: user, email: user.email)
      create(:google_calendar_credential, user: user)
      sign_in user

      expect {
        delete google_calendar_authorization_path
      }.to change(GoogleCalendarCredential, :count).by(-1)

      expect(response).to redirect_to(edit_user_registration_path)
    end
  end
end
