# frozen_string_literal: true

class NotifyAffectedPairsJob < ApplicationJob
  queue_as :default

  def perform(declined_participant_id)
    declined = Participant.find_by(id: declined_participant_id)
    return unless declined&.declined? && declined.event.drawn?

    giver = declined.assignment_as_receiver&.giver
    receiver = declined.assignment_as_giver&.receiver

    [ giver, receiver ].compact.uniq.each do |participant|
      ParticipantMailer.affected_by_decline(participant, declined).deliver_now
    end
  end
end
