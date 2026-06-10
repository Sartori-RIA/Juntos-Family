# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:name) { |n| "User #{n}" }
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password123" }
    password_confirmation { "password123" }

    trait :admin do
      admin { true }
    end

    trait :oauth_only do
      password { nil }
      password_confirmation { nil }

      after(:build) do |user|
        user.user_identities.build(
          provider: UserIdentity::GOOGLE_PROVIDER,
          uid: SecureRandom.hex(8),
          email: user.email
        )
      end
    end
  end
end
