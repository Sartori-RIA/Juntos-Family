require "rails_helper"

RSpec.describe Admin::OverviewMetrics do
  subject(:metrics) { described_class.call }

  it "returns user, product, and activity metrics" do
    expect(metrics).to include(:users, :product, :activity)
    expect(metrics[:users]).to include(:total, :new_last_7_days, :organizers)
    expect(metrics[:product]).to include(:events, :draws_completed, :wishlist_items)
    expect(metrics[:activity]).to include(:dau_organizers, :wau_organizers, :mau_organizers)
  end
end
