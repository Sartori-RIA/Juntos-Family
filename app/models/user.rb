# Account deletion in production must go through Users::DeleteAccount (cascade + analytics anonymization).
class User < ApplicationRecord
  DEVISE_ARGON2_OPTIONS = {}.tap do |options|
    options[:secret] = ENV["ARGON2_SECRET_KEY"] if ENV["ARGON2_SECRET_KEY"].present?
  end.freeze

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, :argon2,
         omniauth_providers: [ :google_oauth2, :google_calendar ],
         argon2_options: DEVISE_ARGON2_OPTIONS

  has_many :events, dependent: :destroy
  has_many :participants, dependent: :nullify
  has_many :user_identities, dependent: :destroy
  has_one :google_calendar_credential, dependent: :destroy

  def google_identity
    user_identities.find_by(provider: UserIdentity::GOOGLE_PROVIDER)
  end

  def google_linked?
    google_identity.present?
  end

  def google_calendar_authorized?
    google_linked? && google_calendar_credential.present?
  end

  def invite_participations
    Participant.for_user(self)
  end

  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :country_code, with: ->(code) { code.to_s.strip.upcase.presence }

  validates :name, presence: true
  validates :country_code, format: { with: /\A[A-Z]{2}\z/ }, allow_blank: true
  validates :preferred_locale, inclusion: { in: ->(_) { I18n.available_locales.map(&:to_s) } }, allow_blank: true

  def admin?
    admin
  end

  def preferred_locale_symbol
    return if preferred_locale.blank?

    I18n.available_locales.find { |locale| locale.to_s.casecmp?(preferred_locale.to_s.tr("_", "-")) }
  end

  def password_required?
    return false if oauth_only? && password.blank? && password_confirmation.blank?
    return true if password.present? || password_confirmation.present?

    user_identities.none? && super
  end

  def oauth_only?
    encrypted_password.blank? && user_identities.any?
  end
end
