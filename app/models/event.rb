class Event < ApplicationRecord
  belongs_to :user

  has_many :participants, dependent: :destroy
  has_many :draw_exclusions, dependent: :destroy
  has_one :draw, dependent: :destroy

  has_one_attached :cover

  validates :title, presence: true
  validates :event_on, presence: true

  def drawn?
    draw&.completed?
  end

  def drawable_participants
    participants.where.not(rsvp_status: :declined)
  end

  def pending_rsvps_count
    participants.pending.count
  end

  def ready_to_draw?
    !drawn? && drawable_participants.size >= 2
  end

  def organizer_status
    return :drawn if drawn?
    return :needs_participants if drawable_participants.size < 2
    return :pending_rsvps if pending_rsvps_count.positive?

    :ready_to_draw
  end
end
