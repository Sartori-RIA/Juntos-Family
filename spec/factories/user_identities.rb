FactoryBot.define do
  factory :user_identity do
    user
    provider { UserIdentity::GOOGLE_PROVIDER }
    sequence(:uid) { |n| "google-uid-#{n}" }
    email { user.email }
  end
end
