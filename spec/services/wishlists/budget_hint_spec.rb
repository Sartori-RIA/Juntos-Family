# frozen_string_literal: true

require "rails_helper"

RSpec.describe Wishlists::BudgetHint do
  let(:event) { events(:natal) }

  it "flags items above the event budget using price_max" do
    event.update!(gift_budget_max: 50)
    item = build(:wishlist_item, price_min: 40, price_max: 60)

    expect(described_class.new(item, event).over_budget?).to be(true)
  end

  it "uses price_min when price_max is blank" do
    event.update!(gift_budget_max: 50)
    item = build(:wishlist_item, price_min: 55, price_max: nil)

    expect(described_class.new(item, event).over_budget?).to be(true)
  end

  it "is false when no budget is set" do
    item = build(:wishlist_item, price_max: 100)

    expect(described_class.new(item, event).over_budget?).to be(false)
  end
end
