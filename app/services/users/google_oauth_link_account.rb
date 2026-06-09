module Users
  class GoogleOauthLinkAccount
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
      return failure(:email_not_verified) unless email_verified?
      return failure(:missing_email) if email.blank?
      return failure(:email_mismatch) unless emails_match?
      return failure(:already_linked) if user_has_google?
      return failure(:uid_taken) if uid_taken_by_other?

      UserIdentity.create!(
        user: @user,
        provider: UserIdentity::GOOGLE_PROVIDER,
        uid: uid,
        email: normalized_email
      )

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

    def uid
      @auth.uid.to_s
    end

    def emails_match?
      normalized_email == @user.email.downcase
    end

    def user_has_google?
      @user.user_identities.exists?(provider: UserIdentity::GOOGLE_PROVIDER)
    end

    def uid_taken_by_other?
      UserIdentity.exists?(provider: UserIdentity::GOOGLE_PROVIDER, uid: uid)
    end
  end
end
