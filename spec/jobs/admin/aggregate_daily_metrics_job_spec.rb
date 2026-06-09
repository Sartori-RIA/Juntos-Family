require "rails_helper"

RSpec.describe Admin::AggregateDailyMetricsJob, type: :job do
  it "delegates to the aggregator" do
    expect(Admin::DailyMetricsAggregator).to receive(:call).with(Date.yesterday)

    described_class.perform_now
  end
end
