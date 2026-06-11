class Participant < ApplicationRecord
  belongs_to :event
  belongs_to :user, optional: true

  has_one :wishlist, dependent: :destroy
  has_one :assignment_as_giver, class_name: "DrawAssignment", foreign_key: :giver_id, dependent: :destroy
  has_one :assignment_as_receiver, class_name: "DrawAssignment", foreign_key: :receiver_id, dependent: :destroy
  has_many :draw_exclusions_as_from, class_name: "DrawExclusion", foreign_key: :from_participant_id,
           dependent: :destroy, inverse_of: :from_participant
  has_many :draw_exclusions_as_to, class_name: "DrawExclusion", foreign_key: :to_participant_id,
           dependent: :destroy, inverse_of: :to_participant

  enum :rsvp_status, { pending: 0, confirmed: 1, declined: 2, maybe: 3 }, default: :pending

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :name, presence: true, length: { maximum: 255 }
  validates :email, presence: true, length: { maximum: 255 }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, uniqueness: { scope: :event_id, case_sensitive: false }
  validates :invite_token, presence: true, uniqueness: true
  validate :event_participant_limit_not_exceeded, on: :create

  before_validation :ensure_invite_token, on: :create
  after_create :create_wishlist!

  scope :for_user, ->(user) { where(user_id: user.id).or(where(email: user.email)) }

  def self.link_orphaned_to_user!(user)
    where(email: user.email, user_id: nil).update_all(user_id: user.id, updated_at: Time.current)
  end

  def invite_url
    Rails.application.routes.url_helpers.invite_url(invite_token, host: default_url_host)
  end

  def rsvp_responded?
    !pending?
  end

  private

  def event_participant_limit_not_exceeded
    return unless event
    return unless event.participant_limit_reached?

    errors.add(:base, :participant_limit_reached, count: Event::MAX_PARTICIPANTS)
  end

  def ensure_invite_token
    self.invite_token ||= loop do
      token = SecureRandom.urlsafe_base64(24)
      break token unless Participant.exists?(invite_token: token)
    end
  end

  def default_url_host
    Rails.application.config.action_mailer.default_url_options[:host] || "localhost"
  end
end
