require "rails_helper"

RSpec.describe Admin::MetricsCsvExporter do
  it "exports daily metrics and summary rows" do
    DailyMetric.create!(metric_on: Date.current, metric_key: "dau_users", value: 3)

    csv = described_class.call

    expect(csv).to include("metric_on,metric_key,value")
    expect(csv).to include("dau_users")
    expect(csv).to include("users_total")
  end
end
