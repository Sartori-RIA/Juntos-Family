class RsvpReminderJob < ApplicationJob
  queue_as :default

  def perform
    Participant.pending.find_each do |participant|
      next if participant.event.event_on < Date.current

      ParticipantMailer.rsvp_reminder(participant).deliver_later
    end
  end
end
