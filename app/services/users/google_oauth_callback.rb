module Users
  class GoogleOauthCallback
    Result = Data.define(:status, :user, :error_key) do
      def success? = status == :success
      def link_required? = status == :link_required
      def failure? = status == :failure
    end

    def self.call(auth:)
      new(auth:).call
    end

    def initialize(auth:)
      @auth = auth
    end

    def call
      return failure(:email_not_verified) unless email_verified?
      return failure(:missing_email) if email.blank?

      identity = UserIdentity.find_by(provider: UserIdentity::GOOGLE_PROVIDER, uid: uid)
      return Result.new(status: :success, user: identity.user, error_key: nil) if identity

      existing = User.find_by(email: normalized_email)
      return Result.new(status: :link_required, user: existing, error_key: nil) if existing

      user = create_user_with_identity!
      Result.new(status: :success, user: user, error_key: nil)
    end

    private

    def create_user_with_identity!
      User.transaction do
        user = User.new(email: normalized_email, name: display_name)
        user.user_identities.build(
          provider: UserIdentity::GOOGLE_PROVIDER,
          uid: uid,
          email: normalized_email
        )
        user.save!
        user
      end
    end

    def failure(error_key)
      Result.new(status: :failure, user: nil, error_key: error_key)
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

    def display_name
      @auth.info.name.presence || email.split("@").first
    end

    def uid
      @auth.uid.to_s
    end
  end
end
