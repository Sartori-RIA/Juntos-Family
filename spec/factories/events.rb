# frozen_string_literal: true

FactoryBot.define do
  factory :event do
    association :user
    title { "Amigo Secreto" }
    description { "Celebração em família" }
    event_on { 1.month.from_now.to_date }

    trait :ready_to_draw do
      after(:create) do |event|
        create(:participant, :confirmed, event: event, name: "Alice", email: "alice@example.com")
        create(:participant, :confirmed, event: event, name: "Bob", email: "bob@example.com")
      end
    end

    trait :drawn do
      after(:create) do |event|
        giver = create(:participant, :confirmed, event: event, name: "Alice", email: "alice@example.com")
        receiver = create(:participant, :confirmed, event: event, name: "Bob", email: "bob@example.com")
        draw = create(:draw, :completed, event: event)
        create(:draw_assignment, draw: draw, giver: giver, receiver: receiver)
      end
    end
  end
end
