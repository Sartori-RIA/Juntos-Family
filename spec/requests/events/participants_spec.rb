require "rails_helper"

RSpec.describe "Events::Participants", type: :request do
  let(:user) { users(:ana) }
  let(:other_user) { users(:bruno) }
  let(:event) { events(:natal) }

  describe "POST /events/:event_id/participants" do
    it "creates a participant for the organizer" do
      sign_in_as user

      expect {
        post event_participants_path(event), params: {
          participant: { name: "Maria", email: "maria@example.com" }
        }
      }.to change(Participant, :count).by(1)

      expect(response).to redirect_to(event_path(event))
      expect(Participant.last.invite_token).to be_present
    end

    it "does not create for another user's event" do
      sign_in_as other_user

      post event_participants_path(event), params: {
        participant: { name: "Hack", email: "hack@example.com" }
      }

      expect(response).to redirect_to(events_path)
    end
  end

  describe "POST /events/:event_id/participants when at capacity" do
    it "redirects when the event already has the participant limit" do
      sign_in_as user
      (Event::MAX_PARTICIPANTS - event.participants.count).times do |index|
        create(:participant, event: event, email: "cap#{index}@example.com")
      end

      expect {
        post event_participants_path(event), params: {
          participant: { name: "Extra", email: "extra@example.com" }
        }
      }.not_to change(Participant, :count)

      expect(response).to redirect_to(event_path(event))
      expect(flash[:alert]).to eq(
        I18n.t("events.participants.create.participant_limit_reached", limit: Event::MAX_PARTICIPANTS)
      )
    end
  end

  describe "DELETE /events/:event_id/participants/:id" do
    it "removes the participant and related draw exclusions" do
      sign_in_as user
      participant = participants(:guest)
      event.draw_exclusions.create!(
        from_participant: participant,
        to_participant: participants(:ana_participant)
      )

      expect {
        delete event_participant_path(event, participant)
      }.to change(Participant, :count).by(-1).and change(DrawExclusion, :count).by(-1)

      expect(response).to redirect_to(event_path(event))
    end
  end

  describe "POST /events/:event_id/participants/:id/send_invite" do
    include ActiveJob::TestHelper

    it "enqueues an invitation email" do
      sign_in_as user
      participant = participants(:guest)

      expect {
        post send_invite_event_participant_path(event, participant)
      }.to have_enqueued_job(SendInvitationJob).with(participant.id)

      expect(response).to redirect_to(event_path(event))
    end

    it "delivers the invitation email" do
      sign_in_as user
      participant = participants(:guest)
      ActionMailer::Base.deliveries.clear

      perform_enqueued_jobs do
        post send_invite_event_participant_path(event, participant)
      end

      expect(response).to redirect_to(event_path(event))
      expect(ActionMailer::Base.deliveries.size).to eq(1)
      expect(ActionMailer::Base.deliveries.last.to).to eq([ participant.email ])
    end
  end
end
