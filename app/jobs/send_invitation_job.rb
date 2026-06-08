class SendInvitationJob < ApplicationJob
  queue_as :default

  def perform(participant_id)
    participant = Participant.find_by(id: participant_id)
    return unless participant

    ParticipantMailer.invitation(participant).deliver_now
  end
end
