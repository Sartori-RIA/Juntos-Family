module Users
  class GoogleOauthLinker
    def self.call(user:, pending:)
      new(user:, pending:).call
    end

    def initialize(user:, pending:)
      @user = user
      @pending = pending
    end

    def call
      UserIdentity.create!(
        user: @user,
        provider: UserIdentity::GOOGLE_PROVIDER,
        uid: @pending.fetch(:uid),
        email: @pending.fetch(:email)
      )
    end
  end
end
