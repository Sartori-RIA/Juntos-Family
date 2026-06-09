# frozen_string_literal: true

module GoogleCalendar
  class UpdateEvent
    Result = Data.define(:status, :error_key) do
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
      return failure(:missing_calendar_event) if @event.google_calendar_event_id.blank?

      client = Client.new(@event.user)
      return failure(:not_authorized) unless client.authorized?

      calendar_event = Google::Apis::CalendarV3::Event.new(
        summary: @event.title,
        description: @event.description,
        start: date_time(@event.event_on),
        end: date_time(@event.event_on + 1.day)
      )

      client.calendar_service.update_event(
        Client::CALENDAR_ID,
        @event.google_calendar_event_id,
        calendar_event
      )

      Result.new(status: :success, error_key: nil)
    rescue Google::Apis::ClientError => e
      return failure(:missing_remote_event) if e.status_code == 404

      Rails.logger.warn("[google_calendar] update_failed event_id=#{@event.id} error=#{e.message}")
      failure(:api_error)
    rescue Google::Apis::Error, NotAuthorizedError => e
      Rails.logger.warn("[google_calendar] update_failed event_id=#{@event.id} error=#{e.message}")
      failure(:api_error)
    end

    private

    def failure(error_key)
      Result.new(status: :failure, error_key: error_key)
    end

    def date_time(date)
      Google::Apis::CalendarV3::EventDateTime.new(date: date.iso8601)
    end
  end
end
