module DrawServices
  class AssignmentGenerator
    class Error < StandardError
      attr_reader :code

      def initialize(code)
        @code = code
        super(code.to_s)
      end
    end

    MAX_ATTEMPTS = 200

    def initialize(event)
      @event = event
      @participants = event.drawable_participants.to_a
      @excluded_pairs = build_excluded_pairs
    end

    def call
      raise Error, :not_enough_participants if @participants.size < 2

      MAX_ATTEMPTS.times do
        receivers = @participants.shuffle
        next unless valid_pairing?(@participants, receivers)

        return @participants.zip(receivers).map do |giver, receiver|
          { giver: giver, receiver: receiver }
        end
      end

      raise Error, :impossible
    end

    private

    def build_excluded_pairs
      @event.draw_exclusions.pluck(:from_participant_id, :to_participant_id).to_set
    end

    def valid_pairing?(givers, receivers)
      givers.each_with_index.all? do |giver, index|
        receiver = receivers[index]
        giver.id != receiver.id && !@excluded_pairs.include?([ giver.id, receiver.id ])
      end
    end
  end
end
