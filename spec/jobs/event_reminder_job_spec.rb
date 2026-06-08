require "rails_helper"

RSpec.describe EventReminderJob, type: :job do
  include ActiveJob::TestHelper

  it "reminds participants with events in three days" do
    event = create(:event, event_on: Date.current + 3.days)
    participant = create(:participant, :confirmed, event: event)
    create(:participant, :declined, event: event, email: "declined@example.com")
    ActionMailer::Base.deliveries.clear

    perform_enqueued_jobs do
      described_class.perform_now
    end

    expect(ActionMailer::Base.deliveries.size).to eq(1)
    expect(ActionMailer::Base.deliveries.last.to).to eq([ participant.email ])
  end

  it "skips participants when the event is not in three days" do
    create(:event, event_on: Date.current + 5.days)
    ActionMailer::Base.deliveries.clear

    perform_enqueued_jobs do
      described_class.perform_now
    end

    expect(ActionMailer::Base.deliveries).to be_empty
  end
end
