# frozen_string_literal: true

class ParticipantMailerPreview < ActionMailer::Preview
  def invitation
    ParticipantMailer.invitation(sample_participant)
  end

  def draw_notification
    ParticipantMailer.draw_notification(sample_participant)
  end

  def rsvp_reminder
    ParticipantMailer.rsvp_reminder(sample_participant)
  end

  def event_reminder
    ParticipantMailer.event_reminder(sample_participant)
  end

  private

  def sample_participant
    Participant.order(:id).first || raise("No participants in database — run seeds or create one for mailer previews")
  end
end
