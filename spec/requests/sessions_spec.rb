require "rails_helper"

RSpec.describe "Sessions", type: :request do
  describe "GET /session/new" do
    it "renders the sign in page" do
      get new_session_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /session" do
    it "signs in with valid credentials" do
      post session_path, params: { email: users(:ana).email, password: "password123" }
      expect(response).to redirect_to(root_path)
      follow_redirect!
      expect(response.body).to include(users(:ana).name)
    end

    it "rejects invalid credentials" do
      post session_path, params: { email: users(:ana).email, password: "wrong" }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "DELETE /session" do
    it "signs out" do
      sign_in_as users(:ana)
      delete session_path
      expect(response).to redirect_to(root_path)
    end
  end
end
