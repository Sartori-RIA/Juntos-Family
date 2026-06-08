require "rails_helper"

RSpec.describe "Events::DrawExclusions when drawn", type: :request do
  let(:user) { users(:ana) }
  let(:event) { create(:event, :drawn, user: user) }

  it "redirects when the event is already drawn" do
    sign_in_as user
    get event_draw_exclusions_path(event)

    expect(response).to redirect_to(event_path(event))
    expect(flash[:alert]).to eq(I18n.t("events.draw_exclusions.index.already_drawn"))
  end
end
