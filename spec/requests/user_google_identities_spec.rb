require "rails_helper"

RSpec.describe "User Google identities", type: :request do
  before do
    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_ID").and_return("test-client-id")
    allow(ENV).to receive(:[]).with("GOOGLE_OAUTH_CLIENT_SECRET").and_return("test-client-secret")
  end

  describe "DELETE /user_google_identity" do
    it "blocks unlink for oauth-only users" do
      user = create(:user, :oauth_only)
      sign_in user

      delete user_google_identity_path

      expect(response).to redirect_to(edit_user_registration_path)
      expect(flash[:alert]).to eq(I18n.t("user_google_identities.destroy.oauth_only"))
      expect(user.user_identities.count).to eq(1)
    end

    it "removes Google identity when user has a password" do
      user = create(:user)
      create(:user_identity, user: user, uid: "linked-uid")
      create(:google_calendar_credential, user: user)
      sign_in user

      expect {
        delete user_google_identity_path
      }.to change(UserIdentity, :count).by(-1)
        .and change(GoogleCalendarCredential, :count).by(-1)

      expect(response).to redirect_to(edit_user_registration_path)
      expect(flash[:notice]).to eq(I18n.t("user_google_identities.destroy.unlinked"))
    end
  end
end
