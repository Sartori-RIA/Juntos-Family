class Participant < ApplicationRecord
  belongs_to :event
  belongs_to :user, optional: true

  enum :rsvp_status, { pending: 0, confirmed: 1, declined: 2, maybe: 3 }, default: :pending

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :email, uniqueness: { scope: :event_id, case_sensitive: false }
end
