class Event < ApplicationRecord
  belongs_to :user

  has_many :participants, dependent: :destroy
  has_many :draw_exclusions, dependent: :destroy
  has_one :draw, dependent: :destroy

  has_one_attached :cover

  MAX_PARTICIPANTS = 30
  MAX_STRING_LENGTH = 255
  MAX_DECIMAL = WishlistItem::MAX_DECIMAL

  validates :title, presence: true, length: { maximum: MAX_STRING_LENGTH }
  validates :event_on, presence: true
  validates :meeting_url, length: { maximum: MAX_STRING_LENGTH }, allow_nil: true
  validates :gift_budget_max,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: MAX_DECIMAL, allow_nil: true }
  validate :meeting_url_must_be_safe, if: -> { remote? && meeting_url.present? }
  validate :calendar_required_for_google_meet, if: :create_google_meet?
  validate :cover_must_be_valid, if: :cover_upload_pending?
  validate :organizer_within_active_event_limit, on: :create

  before_validation :clear_remote_fields_unless_remote

  def drawn?
    draw&.completed?
  end

  def participant_limit_reached?
    participants.count >= MAX_PARTICIPANTS
  end

  def can_add_participant?
    !participant_limit_reached?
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

  def ready_to_exclude?
    drawable_participants.size >= 2
  end

  def ready_to_draw?
    !drawn? && ready_to_exclude?
  end

  def needs_organizer_action?
    drawn? && participants.where.not(post_draw_declined_at: nil).exists?
  end

  def redraw_suggestion_available?
    event_on >= Date.current + Events::PostDrawConfig::REDRAW_SUGGESTION_DAYS
  end

  def organizer_status
    return :needs_organizer_action if needs_organizer_action?
    return :drawn if drawn?
    return :needs_participants if drawable_participants.size < 2
    return :pending_rsvps if pending_rsvps_count.positive?

    :ready_to_draw
  end

  def post_draw_declined_participants
    participants.where.not(post_draw_declined_at: nil)
  end

  def online_meeting?
    remote? && meeting_url.present?
  end

  def needs_google_meet_creation?
    remote? && create_google_meet? && meeting_url.blank? && google_calendar_event_id.blank?
  end

  private

  def organizer_within_active_event_limit
    return unless user
    return if Users::EventEntitlement.new(user).can_create_event?

    errors.add(:base, :event_limit_reached)
  end

  def clear_remote_fields_unless_remote
    return if remote?

    self.meeting_url = nil
    self.create_google_meet = false
  end

  def calendar_required_for_google_meet
    return if user&.google_calendar_authorized?

    errors.add(:create_google_meet, :calendar_not_authorized)
  end

  def meeting_url_must_be_safe
    validator = Events::MeetingUrlValidator.new(meeting_url)
    return if validator.valid?

    errors.add(
      :meeting_url,
      I18n.t(
        "activerecord.errors.models.event.attributes.meeting_url.#{validator.error_key}",
        count: Events::MeetingUrlValidator::MAX_LENGTH
      )
    )
  end

  def cover_upload_pending?
    attachment_changes.present? && attachment_changes["cover"].present?
  end

  def cover_must_be_valid
    validator = Events::CoverAttachmentValidator.new(cover)
    return if validator.valid?

    attachment_changes.delete("cover")
    errors.add(:cover, I18n.t("activerecord.errors.models.event.attributes.cover.#{validator.error_key}"))
  end
end
