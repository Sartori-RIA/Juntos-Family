# frozen_string_literal: true

module GoogleCalendar
  class DeleteEvent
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
      calendar_event_id = @event.google_calendar_event_id
      return Result.new(status: :success, error_key: nil) if calendar_event_id.blank?

      client = Client.new(@event.user)
      return failure(:not_authorized) unless client.authorized?

      client.calendar_service.delete_event(Client::CALENDAR_ID, calendar_event_id)
      Result.new(status: :success, error_key: nil)
    rescue Google::Apis::ClientError => e
      return Result.new(status: :success, error_key: nil) if e.status_code == 404

      Rails.logger.warn("[google_calendar] delete_failed event_id=#{@event.id} error=#{e.message}")
      failure(:api_error)
    rescue Google::Apis::Error, NotAuthorizedError => e
      Rails.logger.warn("[google_calendar] delete_failed event_id=#{@event.id} error=#{e.message}")
      failure(:api_error)
    end

    private

    def failure(error_key)
      Result.new(status: :failure, error_key: error_key)
    end
  end
end
