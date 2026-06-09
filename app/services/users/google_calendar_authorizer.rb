# frozen_string_literal: true

module Users
  class GoogleCalendarAuthorizer
    Result = Data.define(:status, :error_key) do
      def success? = status == :success
      def failure? = status == :failure
    end

    def self.call(user:, auth:)
      new(user:, auth:).call
    end

    def initialize(user:, auth:)
      @user = user
      @auth = auth
    end

    def call
      return failure(:not_linked) unless @user.google_linked?
      return failure(:email_not_verified) unless email_verified?
      return failure(:missing_email) if email.blank?
      return failure(:email_mismatch) unless emails_match?

      credential = @user.google_calendar_credential || @user.build_google_calendar_credential
      credential.assign_attributes(
        access_token: access_token,
        refresh_token: refresh_token.presence || credential.refresh_token,
        expires_at: expires_at
      )
      credential.save!

      Rails.logger.info("[google_calendar] authorized user_id=#{@user.id}")
      Result.new(status: :success, error_key: nil)
    end

    private

    def failure(error_key)
      Result.new(status: :failure, error_key: error_key)
    end

    def email_verified?
      ActiveModel::Type::Boolean.new.cast(@auth.info.email_verified)
    end

    def email
      @auth.info.email.to_s.strip
    end

    def normalized_email
      email.downcase
    end

    def emails_match?
      normalized_email == @user.google_identity.email.downcase
    end

    def access_token
      @auth.credentials.token.to_s
    end

    def refresh_token
      @auth.credentials.refresh_token.to_s
    end

    def expires_at
      expires = @auth.credentials.expires_at
      return nil if expires.blank?

      Time.zone.at(expires)
    end
  end
end
