# frozen_string_literal: true

class OrganizerMailer < ApplicationMailer
  def rsvp_declined_after_draw(event, declined_participant)
    @event = event
    @declined = declined_participant
    @organizer = event.user
    @redraw_suggested = event.redraw_suggestion_available?

    mail to: @organizer.email, subject: t(".subject", event: @event.title)
  end
end
