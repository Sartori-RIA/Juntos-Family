class Draw < ApplicationRecord
  belongs_to :event

  has_many :assignments, class_name: "DrawAssignment", dependent: :destroy

  validates :event_id, uniqueness: true

  def completed?
    completed_at.present?
  end

  def complete!
    update!(completed_at: Time.current)
  end
end
