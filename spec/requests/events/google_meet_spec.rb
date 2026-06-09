# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Events with Google Meet", type: :request do
  let(:organizer) { users(:ana) }

  before do
    sign_in_as organizer
    create(:user_identity, user: organizer, email: organizer.email, uid: "ana-google")
    create(:google_calendar_credential, user: organizer)
  end

  it "allows remote events without meeting_url" do
    post events_path, params: {
      event: {
        title: "Encontro online",
        event_on: 1.month.from_now.to_date,
        remote: "1"
      }
    }

    expect(response).to redirect_to(Event.last)
    expect(Event.last.remote?).to be(true)
    expect(Event.last.meeting_url).to be_blank
  end

  it "creates Meet when toggle is on" do
    allow(GoogleCalendar::Sync).to receive(:after_save!).and_return(
      GoogleCalendar::Sync::Result.new(status: :success, error_key: nil)
    )

    post events_path, params: {
      event: {
        title: "Meet automático",
        event_on: 1.month.from_now.to_date,
        remote: "1",
        create_google_meet: "1"
      }
    }

    expect(GoogleCalendar::Sync).to have_received(:after_save!)
    expect(response).to redirect_to(Event.last)
  end

  it "does not create Meet when toggle is off" do
    expect(GoogleCalendar::CreateEventWithMeet).not_to receive(:call)

    post events_path, params: {
      event: {
        title: "Sem Meet",
        event_on: 1.month.from_now.to_date,
        remote: "1",
        create_google_meet: "0"
      }
    }

    expect(response).to redirect_to(Event.last)
  end

  it "shows warning when Meet sync fails" do
    allow(GoogleCalendar::Sync).to receive(:after_save!).and_return(
      GoogleCalendar::Sync::Result.new(status: :failure, error_key: :api_error)
    )

    post events_path, params: {
      event: {
        title: "Falha Meet",
        event_on: 1.month.from_now.to_date,
        remote: "1",
        create_google_meet: "1"
      }
    }

    expect(flash[:alert]).to eq(I18n.t("events.create.meet_sync_failed"))
  end
end
