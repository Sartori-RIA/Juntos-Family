class UserIdentity < ApplicationRecord
  GOOGLE_PROVIDER = "google_oauth2"

  belongs_to :user

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :provider, presence: true, inclusion: { in: [ GOOGLE_PROVIDER ] }
  validates :uid, presence: true, uniqueness: { scope: :provider }
  validates :email, presence: true
end
