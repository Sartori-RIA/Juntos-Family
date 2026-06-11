# frozen_string_literal: true

module Admin
  class RecentSignups
    LIMIT = 10

    Signup = Data.define(:name, :email, :created_at, :oauth_only)

    def self.call(limit: LIMIT)
      new(limit: limit).call
    end

    def initialize(limit: LIMIT)
      @limit = limit
    end

    def call
      User.includes(:user_identities)
          .order(created_at: :desc)
          .limit(@limit)
          .map do |user|
            Signup.new(
              name: user.name,
              email: user.email,
              created_at: user.created_at,
              oauth_only: user.oauth_only?
            )
          end
    end
  end
end
