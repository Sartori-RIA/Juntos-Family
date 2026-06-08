class EventReminderJob < ApplicationJob
  queue_as :default

  def perform
    target_date = Date.current + 3.days

    Participant.joins(:event).where(events: { event_on: target_date }).find_each do |participant|
      next if participant.declined?

      ParticipantMailer.event_reminder(participant).deliver_later
    end
  end
end
