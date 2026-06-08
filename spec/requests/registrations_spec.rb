require "rails_helper"

RSpec.describe "Registrations", type: :request do
  describe "GET /registration/new" do
    it "renders the sign up page" do
      get new_registration_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /registration" do
    it "creates an account" do
      expect {
        post registration_path, params: {
          user: {
            name: "Maria",
            email: "maria@example.com",
            password: "password123",
            password_confirmation: "password123"
          }
        }
      }.to change(User, :count).by(1)

      expect(response).to redirect_to(root_path)
    end

    it "rejects invalid data" do
      post registration_path, params: {
        user: { name: "", email: "bad", password: "short", password_confirmation: "x" }
      }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
