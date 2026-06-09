require "rails_helper"

RSpec.describe "Admin dashboard", type: :request do
  let(:admin) { users(:admin) }

  describe "GET /admin" do
    it "redirects guests to sign in" do
      get admin_root_path

      expect(response).to redirect_to(new_user_session_path)
    end

    it "denies non-admin users" do
      sign_in_as users(:bruno)

      get admin_root_path

      expect(response).to redirect_to(events_path)
      expect(flash[:alert]).to eq(I18n.t("errors.authorization.denied"))
    end

    it "shows overview metrics for admins" do
      sign_in_as admin

      get admin_root_path

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("admin.dashboard.show.title"))
      expect(response.body).to include(I18n.t("admin.dashboard.show.users.total"))
    end
  end
end
