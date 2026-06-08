class User < ApplicationRecord
  include AuthenticatableWithArgon2

  has_many :events, dependent: :destroy
  has_many :participants, dependent: :nullify

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
