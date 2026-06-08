# frozen_string_literal: true

FactoryBot.define do
  factory :draw_exclusion do
    association :event
    association :from_participant, factory: :participant
    association :to_participant, factory: :participant

    after(:build) do |exclusion|
      exclusion.from_participant.event = exclusion.event
      exclusion.to_participant.event = exclusion.event
    end
  end
end
