require "rails_helper"

RSpec.describe "Devise sessions", type: :request do
  describe "GET /users/sign_in" do
    it "renders the sign in page" do
      get new_user_session_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users/sign_in" do
    it "signs in with valid credentials" do
      user = users(:ana)

      post user_session_path, params: { user: { email: user.email, password: "password123" } }
      expect(response).to redirect_to(events_path)
      follow_redirect!
      expect(response.body).to include(edit_user_registration_path)
      expect(response.body).to include("AS")
    end

    it "rejects invalid credentials" do
      post user_session_path, params: { user: { email: users(:ana).email, password: "wrong" } }
      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "DELETE /users/sign_out" do
    it "signs out" do
      sign_in_as users(:ana)
      delete destroy_user_session_path
      expect(response).to redirect_to(root_path)
    end
  end
end
