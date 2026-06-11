require "rails_helper"

RSpec.describe Admin::DashboardData do
  around do |example|
    original_cache = Rails.cache
    Rails.cache = ActiveSupport::Cache::MemoryStore.new

    example.run
  ensure
    Rails.cache = original_cache
  end

  describe ".call" do
    it "returns metrics, trends, funnel, and recent signups" do
      payload = described_class.call

      expect(payload).to include(:metrics, :trends, :funnel, :recent_signups)
      expect(payload[:metrics]).to include(:users, :product, :activity)
      expect(payload[:recent_signups]).to all(be_a(Admin::RecentSignups::Signup))
    end

    it "caches the dashboard payload" do
      allow(Admin::OverviewMetrics).to receive(:call).and_return(users: { total: 1 }, product: {}, activity: {})
      allow(Admin::OverviewMetrics).to receive(:trends).and_return({})
      allow(Admin::OverviewMetrics).to receive(:funnel).and_return({})
      allow(Admin::RecentSignups).to receive(:call).and_return([])

      2.times { described_class.call }

      expect(Admin::OverviewMetrics).to have_received(:call).once
      expect(Admin::RecentSignups).to have_received(:call).once
    end
  end
end
