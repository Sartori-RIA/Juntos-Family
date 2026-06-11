# frozen_string_literal: true

require "rails_helper"

RSpec.describe Participants::RsvpChangeHandler do
  include ActiveJob::TestHelper

  let(:event) { create(:event, :drawn, event_on: 1.month.from_now.to_date) }
  let(:participant) { event.participants.find_by(email: "bob@example.com") }

  before { participant.update!(rsvp_status: :confirmed) }

  it "flags post-draw decline and enqueues notifications" do
    clear_enqueued_jobs
    participant.update!(rsvp_status: :declined)

    described_class.new(participant, previous_status: "confirmed").call

    expect(participant.reload.post_draw_declined_at).to be_present
    expect(NotifyOrganizerDeclineJob).to have_been_enqueued.with(event.id, participant.id)
    expect(NotifyAffectedPairsJob).to have_been_enqueued.with(participant.id)
  end

  it "does nothing when the event is not drawn" do
    event.draw.destroy!
    participant.update!(rsvp_status: :declined)

    expect {
      described_class.new(participant.reload, previous_status: "confirmed").call
    }.not_to have_enqueued_job(NotifyOrganizerDeclineJob)
  end
end
