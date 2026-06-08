require "rails_helper"

RSpec.describe "Devise registrations", type: :request do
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

      expect(response).to redirect_to(events_path)
    end

    it "rejects invalid data" do
      post user_registration_path, params: {
        user: { name: "", email: "bad", password: "short", password_confirmation: "x" }
      }
      expect(response).to have_http_status(:unprocessable_content)
    end
  end
end
