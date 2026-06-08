class DrawAssignment < ApplicationRecord
  belongs_to :draw
  belongs_to :giver, class_name: "Participant"
  belongs_to :receiver, class_name: "Participant"

  validates :giver_id, uniqueness: { scope: :draw_id }
end
