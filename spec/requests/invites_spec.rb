require "rails_helper"

RSpec.describe "Invites", type: :request do
  let(:participant) { participants(:guest) }

  describe "GET /invites/:token" do
    it "shows the invite page without authentication" do
      get invite_path(participant.invite_token)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(participant.event.title)
    end

    it "redirects for an invalid token" do
      get invite_path("invalid-token")

      expect(response).to redirect_to(root_path)
    end
  end

  describe "PATCH /invites/:token" do
    it "updates RSVP status" do
      patch invite_update_path(participant.invite_token), params: {
        participant: { rsvp_status: "confirmed" }
      }

      expect(response).to redirect_to(invite_path(participant.invite_token))
      expect(participant.reload.confirmed?).to be(true)
    end
  end

  describe "GET /invites/:token for a drawn event" do
    it "shows assignment context" do
      event = create(:event, :drawn)
      giver = event.participants.find_by(email: "alice@example.com")

      get invite_path(giver.invite_token)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(event.title)
    end
  end
end
