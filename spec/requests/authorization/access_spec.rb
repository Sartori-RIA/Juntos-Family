require "rails_helper"

RSpec.describe "Authorization", type: :request do
  it "redirects guests away from protected routes" do
    get events_path

    expect(response).to redirect_to(new_user_session_path)
  end

  it "redirects unauthorized organizers with a flash message" do
    sign_in_as users(:bruno)
    get event_path(events(:natal))

    expect(response).to redirect_to(events_path)
    expect(flash[:alert]).to eq(I18n.t("errors.authorization.denied"))
  end
end
