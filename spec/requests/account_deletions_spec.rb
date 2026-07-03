# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Account deletions", type: :request do
  describe "GET /account/delete" do
    it "renders the confirmation page" do
      user = create(:user)
      create(:event, user: user)

      sign_in user
      get delete_account_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("account_deletions.show.title"))
    end

    it "redirects admins back to account settings" do
      admin = create(:user, :admin)

      sign_in admin
      get delete_account_path

      expect(response).to redirect_to(edit_user_registration_path)
      follow_redirect!
      expect(response.body).to include(I18n.t("account.deletions.danger_zone.admin_blocked"))
    end
  end

  describe "DELETE /account" do
    it "deletes the account when the password is correct" do
      user = create(:user)
      create(:event, user: user)

      sign_in_as(user)

      expect {
        delete account_path, params: { account_deletion: { current_password: "password123" } }
      }.to change(User, :count).by(-1)
        .and change(Event, :count).by(-1)

      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include(I18n.t("account_deletions.destroy.destroyed"))
    end

    it "rejects an incorrect password" do
      user = create(:user)

      sign_in_as(user)

      expect {
        delete account_path, params: { account_deletion: { current_password: "wrong-password" } }
      }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.body).to include(I18n.t("account_deletions.destroy.invalid_password"))
    end

    it "deletes oauth-only accounts when the confirmation phrase matches" do
      user = create(:user, :oauth_only)

      sign_in user

      expect {
        delete account_path,
               params: { account_deletion: { confirmation: "EXCLUIR" } },
               headers: { "Accept-Language" => "pt-BR" }
      }.to change(User, :count).by(-1)

      expect(response).to redirect_to(root_path)
    end

    it "blocks admin deletion" do
      admin = create(:user, :admin)

      sign_in admin

      expect {
        delete account_path, params: { account_deletion: { confirmation: "EXCLUIR" } }
      }.not_to change(User, :count)

      expect(response).to redirect_to(edit_user_registration_path)
    end
  end

  describe "DELETE /users via Devise" do
    it "redirects to the dedicated deletion flow" do
      user = create(:user)

      sign_in user
      delete user_registration_path

      expect(response).to redirect_to(delete_account_path)
    end
  end
end
