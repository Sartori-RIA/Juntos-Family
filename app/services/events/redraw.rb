# frozen_string_literal: true

module Events
  class Redraw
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

      participant_ids = nil

      ActiveRecord::Base.transaction do
        draw = @event.draw
        draw.assignments.destroy_all
        pairs = DrawServices::AssignmentGenerator.new(@event).call

        pairs.each do |pair|
          draw.assignments.create!(giver: pair[:giver], receiver: pair[:receiver])
        end

        draw.complete!
        clear_post_draw_flags!
        participant_ids = @event.participants.where.not(rsvp_status: :declined).pluck(:id)
      end

      NotifyPairReassignmentJob.perform_later(@event.id, participant_ids)
      participant_ids
    end

    private

    def clear_post_draw_flags!
      @event.participants.where.not(post_draw_declined_at: nil).update_all(post_draw_declined_at: nil, updated_at: Time.current)
    end
  end
end
