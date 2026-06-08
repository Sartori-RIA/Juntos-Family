# frozen_string_literal: true

FactoryBot.define do
  factory :draw do
    association :event

    trait :completed do
      completed_at { Time.current }
    end
  end
end
