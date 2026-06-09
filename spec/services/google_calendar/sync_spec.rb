# frozen_string_literal: true

require "rails_helper"

RSpec.describe GoogleCalendar::Sync do
  let(:user) { create(:user) }
  let(:event) do
    create(:event, user: user, remote: true, create_google_meet: true, meeting_url: nil, title: "Online", event_on: Date.current)
  end

  before do
    create(:user_identity, user: user, email: user.email)
    create(:google_calendar_credential, user: user)
  end

  it "creates Meet metadata after save when requested" do
    allow(GoogleCalendar::CreateEventWithMeet).to receive(:call).with(event).and_return(
      GoogleCalendar::CreateEventWithMeet::Result.new(
        status: :success,
        meeting_url: "https://meet.google.com/abc-defg-hij",
        calendar_event_id: "gcal-1",
        error_key: nil
      )
    )

    result = described_class.after_save!(event)

    expect(result).to be_success
    event.reload
    expect(event.meeting_url).to eq("https://meet.google.com/abc-defg-hij")
    expect(event.meet_auto_created).to be(true)
    expect(event.google_calendar_event_id).to eq("gcal-1")
  end

  it "removes calendar event when remote toggle is turned off" do
    event.update!(meeting_url: "https://meet.google.com/abc-defg-hij", meet_auto_created: true, google_calendar_event_id: "gcal-1")
    allow(GoogleCalendar::DeleteEvent).to receive(:call).with(event).and_return(
      GoogleCalendar::DeleteEvent::Result.new(status: :success, error_key: nil)
    )

    event.update!(remote: false)
    result = described_class.after_save!(event)

    expect(result).to be_success
    expect(GoogleCalendar::DeleteEvent).to have_received(:call).with(event)
    expect(event.reload.google_calendar_event_id).to be_nil
  end
end
