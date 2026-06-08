class ParticipantMailer < ApplicationMailer
  def invitation(participant)
    @participant = participant
    @event = participant.event

    mail to: participant.email, subject: t(".subject", event: @event.title)
  end

  def draw_notification(participant)
    @participant = participant
    @event = participant.event

    mail to: participant.email, subject: t(".subject", event: @event.title)
  end

  def rsvp_reminder(participant)
    @participant = participant
    @event = participant.event

    mail to: participant.email, subject: t(".subject", event: @event.title)
  end

  def event_reminder(participant)
    @participant = participant
    @event = participant.event

    mail to: participant.email, subject: t(".subject", event: @event.title)
  end
end
