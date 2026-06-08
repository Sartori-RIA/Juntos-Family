require "rails_helper"

RSpec.describe "Authorization for events", type: :request do
  let(:organizer) { users(:ana) }
  let(:intruder) { users(:bruno) }
  let(:event) { events(:natal) }

  describe "organizer routes" do
    it "denies another user from viewing the event" do
      sign_in_as intruder

      get event_path(event)

      expect(response).to redirect_to(events_path)
      expect(flash[:alert]).to eq(I18n.t("errors.authorization.denied"))
    end

    it "denies another user from running the draw" do
      sign_in_as intruder

      post event_draw_path(event)

      expect(response).to redirect_to(events_path)
      expect(event.reload.drawn?).to be_falsey
    end

    it "denies another user from managing participants" do
      sign_in_as intruder

      get new_event_participant_path(event)

      expect(response).to redirect_to(events_path)
    end
  end
end
