# frozen_string_literal: true

require "rails_helper"

RSpec.describe OrganizerMailer, type: :mailer do
  let(:event) { create(:event, :drawn, event_on: 1.month.from_now.to_date) }
  let(:declined) { event.participants.find_by(email: "bob@example.com") }
  let(:mail) { described_class.rsvp_declined_after_draw(event, declined) }

  it "emails the organizer" do
    expect(mail.to).to eq([ event.user.email ])
    expect(mail.subject).to include(event.title)
    expect(mail.body.encoded).to include(declined.name)
  end
end
