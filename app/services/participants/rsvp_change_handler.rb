# frozen_string_literal: true

module Participants
  class RsvpChangeHandler
    def initialize(participant, previous_status:)
      @participant = participant
      @previous_status = previous_status.to_s
      @event = participant.event
    end

    def call
      return unless @event.drawn?
      return unless declined_after_draw?

      @participant.update_column(:post_draw_declined_at, Time.current)
      NotifyOrganizerDeclineJob.perform_later(@event.id, @participant.id)
      NotifyAffectedPairsJob.perform_later(@participant.id)
    end

    private

    def declined_after_draw?
      @participant.declined? && @previous_status != "declined"
    end
  end
end
