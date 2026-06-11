require "rails_helper"

RSpec.describe "Events::DrawExclusions", type: :request do
  let(:user) { users(:ana) }
  let(:event) { events(:natal) }
  let(:from_participant) { participants(:guest) }
  let(:to_participant) { participants(:ana_participant) }

  describe "GET /events/:event_id/draw_exclusions" do
    it "lists exclusions for the organizer" do
      sign_in_as user
      get event_draw_exclusions_path(event)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("events.draw_exclusions.index.title"))
    end

    it "redirects when fewer than two eligible participants" do
      sign_in_as user
      solo_event = create(:event, user: user)
      create(:participant, :confirmed, event: solo_event)

      get event_draw_exclusions_path(solo_event)

      expect(response).to redirect_to(event_path(solo_event))
      expect(flash[:alert]).to eq(I18n.t("events.draw_exclusions.index.insufficient_participants"))
    end
  end

  describe "POST /events/:event_id/draw_exclusions" do
    it "creates a one-way exclusion" do
      sign_in_as user

      expect {
        post event_draw_exclusions_path(event), params: {
          from_participant_id: from_participant.id,
          to_participant_id: to_participant.id
        }
      }.to change(DrawExclusion, :count).by(1)

      expect(response).to redirect_to(event_draw_exclusions_path(event))
    end

    it "creates mutual exclusions for couples" do
      sign_in_as user

      expect {
        post event_draw_exclusions_path(event), params: {
          from_participant_id: from_participant.id,
          to_participant_id: to_participant.id,
          couple: "1"
        }
      }.to change(DrawExclusion, :count).by(2)

      expect(response).to redirect_to(event_draw_exclusions_path(event))
    end

    it "redirects with validation errors for duplicate exclusions" do
      sign_in_as user
      event.draw_exclusions.create!(from_participant: from_participant, to_participant: to_participant)

      post event_draw_exclusions_path(event), params: {
        from_participant_id: from_participant.id,
        to_participant_id: to_participant.id
      }

      expect(response).to redirect_to(event_draw_exclusions_path(event))
      expect(flash[:alert]).to be_present
    end
  end

  describe "DELETE /events/:event_id/draw_exclusions/:id" do
    it "removes an exclusion" do
      sign_in_as user
      exclusion = event.draw_exclusions.create!(
        from_participant: from_participant,
        to_participant: to_participant
      )

      expect {
        delete event_draw_exclusion_path(event, exclusion)
      }.to change(DrawExclusion, :count).by(-1)

      expect(response).to redirect_to(event_draw_exclusions_path(event))
    end
  end
end
