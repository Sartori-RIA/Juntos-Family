class User < ApplicationRecord
  DEVISE_ARGON2_OPTIONS = {}.tap do |options|
    options[:secret] = ENV["ARGON2_SECRET_KEY"] if ENV["ARGON2_SECRET_KEY"].present?
  end.freeze

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :argon2,
         argon2_options: DEVISE_ARGON2_OPTIONS

  has_many :events, dependent: :destroy
  has_many :participants, dependent: :nullify

  def invite_participations
    Participant.for_user(self)
  end

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :name, presence: true
end
