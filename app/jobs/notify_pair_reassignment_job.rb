# frozen_string_literal: true

class NotifyPairReassignmentJob < ApplicationJob
  queue_as :default

  def perform(event_id, participant_ids)
    event = Event.find_by(id: event_id)
    return unless event&.drawn?

    Participant.where(id: participant_ids).find_each do |participant|
      ParticipantMailer.pair_reassigned(participant, event).deliver_now
    end
  end
end
