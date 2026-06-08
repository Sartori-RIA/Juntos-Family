# frozen_string_literal: true

FactoryBot.define do
  factory :participant do
    association :event
    sequence(:name) { |n| "Participant #{n}" }
    sequence(:email) { |n| "participant#{n}@example.com" }
    rsvp_status { :pending }

    trait :confirmed do
      rsvp_status { :confirmed }
    end

    trait :declined do
      rsvp_status { :declined }
    end

    trait :maybe do
      rsvp_status { :maybe }
    end
  end
end
