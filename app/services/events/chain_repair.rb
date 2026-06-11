# frozen_string_literal: true

module Events
  class ChainRepair
    class Error < StandardError
      attr_reader :code

      def initialize(code)
        @code = code
        super(code.to_s)
      end
    end

    def initialize(event)
      @event = event
    end

    def call
      raise Error, :not_drawn unless @event.drawn?

      declined_list = @event.post_draw_declined_participants.order(:id).to_a
      raise Error, :declined_not_flagged if declined_list.empty?

      draw = @event.draw
      affected_ids = []

      ActiveRecord::Base.transaction do
        declined_list.each do |declined|
          affected_ids.concat(repair_one!(draw, declined))
        end

        declined_list.each { |participant| participant.update!(post_draw_declined_at: nil) }
      end

      NotifyPairReassignmentJob.perform_later(@event.id, affected_ids.uniq)
      affected_ids.uniq
    end

    private

    def repair_one!(draw, declined)
      incoming = draw.assignments.find_by(receiver: declined)
      outgoing = draw.assignments.find_by(giver: declined)

      raise Error, :invalid_assignments if incoming.nil? || outgoing.nil?

      giver = incoming.giver
      new_receiver = outgoing.receiver

      pair_allowed!(giver, new_receiver)
      incoming.update!(receiver: new_receiver)
      outgoing.destroy!

      [ giver.id, new_receiver.id ]
    end

    def pair_allowed!(giver, receiver)
      raise Error, :self_pair if giver.id == receiver.id
      raise Error, :replacement_declined if receiver.declined?

      excluded = @event.draw_exclusions.exists?(from_participant_id: giver.id, to_participant_id: receiver.id)
      raise Error, :excluded_pair if excluded
    end
  end
end
