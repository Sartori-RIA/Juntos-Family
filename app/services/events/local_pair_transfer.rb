# frozen_string_literal: true

module Events
  class LocalPairTransfer
    class Error < StandardError
      attr_reader :code

      def initialize(code)
        @code = code
        super(code.to_s)
      end
    end

    def initialize(event, declined:, replacement:)
      @event = event
      @declined = declined
      @replacement = replacement
    end

    def call
      validate!

      affected_ids = []
      draw = @event.draw

      ActiveRecord::Base.transaction do
        giver_of_declined = @declined.assignment_as_receiver&.giver
        receiver_of_declined = @declined.assignment_as_giver&.receiver
        giver_of_replacement = @replacement.assignment_as_receiver&.giver
        receiver_of_replacement = @replacement.assignment_as_giver&.receiver

        raise Error, :invalid_assignments if [ giver_of_declined, receiver_of_declined, giver_of_replacement, receiver_of_replacement ].any?(&:nil?)

        reassign!(draw, giver_of_declined, @replacement)
        reassign!(draw, @replacement, receiver_of_declined)
        reassign!(draw, giver_of_replacement, receiver_of_replacement)

        @declined.update!(post_draw_declined_at: nil)
        affected_ids = [ giver_of_declined, receiver_of_declined, giver_of_replacement, receiver_of_replacement, @replacement ].map(&:id).uniq
      end

      NotifyPairReassignmentJob.perform_later(@event.id, affected_ids)
      affected_ids
    end

    private

    def validate!
      raise Error, :not_drawn unless @event.drawn?
      raise Error, :declined_not_flagged unless @declined.post_draw_declined_at.present?
      raise Error, :same_participant if @declined.id == @replacement.id
      raise Error, :replacement_declined if @replacement.declined?
      raise Error, :wrong_event unless @declined.event_id == @event.id && @replacement.event_id == @event.id
    end

    def reassign!(draw, giver, receiver)
      assignment = draw.assignments.find_by!(giver: giver)
      pair_allowed!(giver, receiver)
      assignment.update!(receiver: receiver)
    end

    def pair_allowed!(giver, receiver)
      raise Error, :self_pair if giver.id == receiver.id

      excluded = @event.draw_exclusions.exists?(from_participant_id: giver.id, to_participant_id: receiver.id)
      raise Error, :excluded_pair if excluded
    end
  end
end
