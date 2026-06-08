module DrawServices
  class ExclusionRules
    def self.add_couple(event, participant_a, participant_b)
      event.transaction do
        event.draw_exclusions.find_or_create_by!(
          from_participant: participant_a,
          to_participant: participant_b
        )
        event.draw_exclusions.find_or_create_by!(
          from_participant: participant_b,
          to_participant: participant_a
        )
      end
    end
  end
end
