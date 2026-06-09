# frozen_string_literal: true

module GoogleCalendar
  class SyncMeetLinkJob < ApplicationJob
    queue_as :default

    def perform(event_id, action = :create)
      event = Event.find_by(id: event_id)
      return unless event

      sync = Sync.new(event)

      case action.to_s
      when "create"
        sync.after_save!
      when "update"
        sync.update!
      when "delete"
        sync.remove!
      end
    end
  end
end
