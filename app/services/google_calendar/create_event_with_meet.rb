# frozen_string_literal: true

module GoogleCalendar
  class CreateEventWithMeet
    Result = Data.define(:status, :meeting_url, :calendar_event_id, :error_key) do
      def success? = status == :success
      def failure? = status == :failure
    end

    def self.call(event)
      new(event).call
    end

    def initialize(event)
      @event = event
    end

    def call
      return failure(:not_requested) unless @event.create_google_meet?
      return failure(:manual_url_present) if @event.meeting_url.present?

      client = Client.new(@event.user)
      return failure(:not_authorized) unless client.authorized?

      calendar_event = Google::Apis::CalendarV3::Event.new(
        summary: @event.title,
        description: @event.description,
        start: date_time(@event.event_on),
        end: date_time(@event.event_on + 1.day),
        conference_data: Google::Apis::CalendarV3::ConferenceData.new(
          create_request: Google::Apis::CalendarV3::CreateConferenceRequest.new(
            request_id: SecureRandom.uuid,
            conference_solution_key: Google::Apis::CalendarV3::ConferenceSolutionKey.new(type: "hangoutsMeet")
          )
        )
      )

      created = client.calendar_service.insert_event(
        Client::CALENDAR_ID,
        calendar_event,
        conference_data_version: 1
      )

      meeting_url = extract_meet_url(created)
      return failure(:no_meet_link) if meeting_url.blank?

      Result.new(status: :success, meeting_url: meeting_url, calendar_event_id: created.id, error_key: nil)
    rescue Google::Apis::Error, NotAuthorizedError => e
      Rails.logger.warn("[google_calendar] create_failed event_id=#{@event.id} error=#{e.message}")
      failure(:api_error)
    end

    private

    def failure(error_key)
      Result.new(status: :failure, error_key: error_key, meeting_url: nil, calendar_event_id: nil)
    end

    def date_time(date)
      Google::Apis::CalendarV3::EventDateTime.new(date: date.iso8601)
    end

    def extract_meet_url(calendar_event)
      calendar_event.hangout_link.presence ||
        calendar_event.conference_data&.entry_points&.find { |entry| entry.entry_point_type == "video" }&.uri
    end
  end
end
