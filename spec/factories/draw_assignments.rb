# frozen_string_literal: true

FactoryBot.define do
  factory :draw_assignment do
    draw { association :draw }
    giver { association :participant, event: draw.event }
    receiver { association :participant, event: draw.event }
  end
end
