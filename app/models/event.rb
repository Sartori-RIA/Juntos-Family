class Event < ApplicationRecord
  belongs_to :user

  has_many :participants, dependent: :destroy
  has_many :draw_exclusions, dependent: :destroy
  has_one :draw, dependent: :destroy

  has_one_attached :cover

  validates :title, presence: true
  validates :event_on, presence: true
  validates :meeting_url, presence: true, if: :remote?
  validate :meeting_url_must_be_safe, if: -> { remote? && meeting_url.present? }

  before_validation :clear_meeting_url_unless_remote

  def drawn?
    draw&.completed?
  end

  def drawable_participants
    if participants.loaded?
      participants.reject(&:declined?)
    else
      participants.where.not(rsvp_status: :declined)
    end
  end

  def pending_rsvps_count
    if participants.loaded?
      participants.count(&:pending?)
    else
      participants.pending.count
    end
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

  def online_meeting?
    remote? && meeting_url.present?
  end

  private

  def clear_meeting_url_unless_remote
    self.meeting_url = nil unless remote?
  end

  def meeting_url_must_be_safe
    validator = Events::MeetingUrlValidator.new(meeting_url)
    return if validator.valid?

    errors.add(:meeting_url, I18n.t("activerecord.errors.models.event.attributes.meeting_url.#{validator.error_key}"))
  end
end
