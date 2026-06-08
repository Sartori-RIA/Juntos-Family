require "rails_helper"

RSpec.describe RsvpReminderJob, type: :job do
  include ActiveJob::TestHelper

  before do
    Participant.pending.update_all(rsvp_status: Participant.rsvp_statuses[:confirmed])
    ActionMailer::Base.deliveries.clear
  end

  it "reminds pending participants for upcoming events" do
    event = create(:event, event_on: Date.current + 7.days)
    pending = create(:participant, event: event, rsvp_status: :pending)
    create(:participant, :confirmed, event: event, email: "confirmed@example.com")
    ActionMailer::Base.deliveries.clear

    perform_enqueued_jobs do
      described_class.perform_now
    end

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    expect(ActionMailer::Base.deliveries.last.to).to eq([ pending.email ])
  end

  it "skips pending participants for past events" do
    event = create(:event, event_on: Date.current - 1.day)
    create(:participant, event: event, rsvp_status: :pending)
    ActionMailer::Base.deliveries.clear

    perform_enqueued_jobs do
      described_class.perform_now
    end

    expect(ActionMailer::Base.deliveries).to be_empty
  end
end
