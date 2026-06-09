# frozen_string_literal: true

require "rails_helper"

RSpec.describe GoogleCalendar::CreateEventWithMeet do
  let(:user) { create(:user) }
  let(:event) do
    create(:event, user: user, remote: true, create_google_meet: true, meeting_url: nil, title: "Natal", event_on: Date.new(2026, 12, 25))
  end

  before do
    create(:user_identity, user: user, email: user.email)
    create(:google_calendar_credential, user: user)
  end

  it "returns skipped failure when toggle is off" do
    event.update!(create_google_meet: false)

    result = described_class.call(event)

    expect(result).to be_failure
    expect(result.error_key).to eq(:not_requested)
  end

  it "creates a calendar event with Meet link" do
    calendar_event = instance_double(
      Google::Apis::CalendarV3::Event,
      id: "calendar-event-1",
      hangout_link: "https://meet.google.com/abc-defg-hij"
    )
    service = instance_double(Google::Apis::CalendarV3::CalendarService, insert_event: calendar_event)
    client = instance_double(GoogleCalendar::Client, authorized?: true, calendar_service: service)

    allow(GoogleCalendar::Client).to receive(:new).with(user).and_return(client)

    result = described_class.call(event)

    expect(result).to be_success
    expect(result.meeting_url).to eq("https://meet.google.com/abc-defg-hij")
    expect(result.calendar_event_id).to eq("calendar-event-1")
    expect(service).to have_received(:insert_event).with(
      "primary",
      an_instance_of(Google::Apis::CalendarV3::Event),
      conference_data_version: 1
    )
  end

  it "does not call the API when a manual URL is present" do
    event.update!(meeting_url: "https://meet.google.com/manual-link")

    expect(GoogleCalendar::Client).not_to receive(:new)

    result = described_class.call(event)

    expect(result.error_key).to eq(:manual_url_present)
  end
end
