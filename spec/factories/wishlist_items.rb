# frozen_string_literal: true

FactoryBot.define do
  factory :wishlist_item do
    association :wishlist
    url { "https://www.example.com/product/1" }
    notes { "Optional notes" }
  end
end
