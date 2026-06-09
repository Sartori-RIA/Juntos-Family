# frozen_string_literal: true

FactoryBot.define do
  factory :google_calendar_credential do
    association :user
    access_token { "access-token-#{SecureRandom.hex(4)}" }
    refresh_token { "refresh-token-#{SecureRandom.hex(4)}" }
    expires_at { 1.hour.from_now }
  end
end
