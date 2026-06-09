# frozen_string_literal: true

module GoogleCalendar
  class Sync
    Result = Data.define(:status, :error_key) do
      def success? = status == :success
      def failure? = status == :failure
      def skipped? = status == :skipped
    end

    def self.after_save!(event)
      new(event).after_save!
    end

    def self.before_destroy!(event)
      new(event).before_destroy!
    end

    def initialize(event)
      @event = event
    end

    def after_save!
      if should_remove_calendar_event?
        remove_calendar_event!
      elsif @event.needs_google_meet_creation?
        create_meet!
      elsif @event.google_calendar_event_id.present? && @event.saved_change_to_event_on?
        update_calendar_event!
      else
        Result.new(status: :skipped, error_key: nil)
      end
    end

    def before_destroy!
      return Result.new(status: :skipped, error_key: nil) if @event.google_calendar_event_id.blank?

      DeleteEvent.call(@event)
    end

    def update!
      update_calendar_event!
    end

    def remove!
      remove_calendar_event!
    end

    private

    def should_remove_calendar_event?
      @event.google_calendar_event_id.present? && (!@event.remote? || !@event.create_google_meet?)
    end

    def create_meet!
      result = CreateEventWithMeet.call(@event)
      return Result.new(status: :failure, error_key: result.error_key) unless result.success?

      @event.update!(
        meeting_url: result.meeting_url,
        google_calendar_event_id: result.calendar_event_id,
        meet_auto_created: true
      )

      Result.new(status: :success, error_key: nil)
    end

    def update_calendar_event!
      result = UpdateEvent.call(@event)
      Result.new(status: result.success? ? :success : :failure, error_key: result.error_key)
    end

    def remove_calendar_event!
      DeleteEvent.call(@event)
      @event.update!(
        google_calendar_event_id: nil,
        meet_auto_created: false,
        meeting_url: nil
      )
      Result.new(status: :success, error_key: nil)
    end
  end
end
