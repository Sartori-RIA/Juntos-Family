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

  def wishlist_updated(giver, receiver, event)
    @giver = giver
    @receiver = receiver
    @event = event

    mail to: giver.email, subject: t(".subject", event: @event.title, name: @receiver.name)
  end

  def affected_by_decline(participant, declined_participant)
    @participant = participant
    @declined = declined_participant
    @event = participant.event

    mail to: participant.email, subject: t(".subject", event: @event.title, name: @declined.name)
  end

  def pair_reassigned(participant, event)
    @participant = participant
    @event = event

    mail to: participant.email, subject: t(".subject", event: @event.title)
  end
end
