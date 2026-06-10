require "rails_helper"

RSpec.describe "Devise registrations", type: :request do
  include ActiveJob::TestHelper
  describe "GET /users/sign_up" do
    it "renders the sign up page" do
      get new_user_registration_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users" do
    it "creates an account" do
      expect {
        post user_registration_path, params: {
          user: {
            name: "Maria",
            email: "maria@example.com",
            password: "password123",
            password_confirmation: "password123"
          }
        }
      }.to change(User, :count).by(1)
        .and have_enqueued_job(SendWelcomeEmailJob)

      expect(response).to redirect_to(events_path)
    end

    it "rejects invalid data" do
      post user_registration_path, params: {
        user: { name: "", email: "bad", password: "short", password_confirmation: "x" }
      }
      expect(response).to have_http_status(:unprocessable_content)
    end

    it "ignores admin flag in params" do
      post user_registration_path, params: {
        user: {
          name: "Hacker",
          email: "hacker@example.com",
          password: "password123",
          password_confirmation: "password123",
          admin: true
        }
      }

      expect(User.find_by(email: "hacker@example.com")).not_to be_admin
    end
  end

  describe "GET /users/edit" do
    it "renders for OAuth-only users" do
      user = create(:user, :oauth_only)

      sign_in user

      get edit_user_registration_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("devise.registrations.edit.oauth_hint"))
    end
  end

  describe "PATCH /users" do
    it "lets OAuth-only users set a password without current password" do
      user = create(:user, :oauth_only)

      sign_in user

      patch user_registration_path, params: {
        user: {
          name: "Updated Name",
          password: "newpassword123",
          password_confirmation: "newpassword123"
        }
      }

      expect(response).to redirect_to(root_path)
      follow_redirect!
      user.reload
      expect(user.name).to eq("Updated Name")
      expect(user.oauth_only?).to be(false)
      expect(user.valid_password?("newpassword123")).to be(true)
    end

    it "requires current password for users with a password" do
      user = create(:user)

      sign_in_as(user)

      patch user_registration_path, params: {
        user: {
          name: "Updated Name",
          password: "newpassword123",
          password_confirmation: "newpassword123"
        }
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(user.reload.name).not_to eq("Updated Name")
    end
  end
end
