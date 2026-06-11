# frozen_string_literal: true

class NotifyOrganizerDeclineJob < ApplicationJob
  queue_as :default

  def perform(event_id, participant_id)
    event = Event.find_by(id: event_id)
    participant = Participant.find_by(id: participant_id)
    return unless event&.drawn? && participant&.declined?

    OrganizerMailer.rsvp_declined_after_draw(event, participant).deliver_now
  end
end
