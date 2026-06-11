class DrawExclusion < ApplicationRecord
  belongs_to :event
  belongs_to :from_participant, class_name: "Participant", inverse_of: :draw_exclusions_as_from
  belongs_to :to_participant, class_name: "Participant", inverse_of: :draw_exclusions_as_to

  validate :participants_belong_to_event
  validate :cannot_exclude_self

  validates :from_participant_id,
            uniqueness: { scope: [ :event_id, :to_participant_id ] }

  private

  def participants_belong_to_event
    return if from_participant&.event_id == event_id && to_participant&.event_id == event_id

    errors.add(:base, :invalid_participants)
  end

  def cannot_exclude_self
    return unless from_participant_id == to_participant_id

    errors.add(:base, :self_exclusion)
  end
end
