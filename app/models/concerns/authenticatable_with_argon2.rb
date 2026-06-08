module AuthenticatableWithArgon2
  extend ActiveSupport::Concern

  included do
    attr_reader :password

    validates :password, length: { minimum: 8 }, if: -> { password.present? }
    validates :password, confirmation: true, if: -> { password.present? }
    validates :password_digest, presence: true, on: :create
  end

  def password=(unencrypted_password)
    @password = unencrypted_password
    return if unencrypted_password.blank?

    self.password_digest = Argon2::Password.create(unencrypted_password)
  end

  def authenticate(unencrypted_password)
    return false if password_digest.blank?

    Argon2::Password.verify_password(unencrypted_password, password_digest)
  rescue Argon2::Argon2Error
    false
  end
end
