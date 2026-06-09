require "rails_helper"

RSpec.describe Admin::DailyMetricsAggregator do
  let(:day) { Date.current }

  before do
    PlatformEvent.create!(
      name: "user.signed_in",
      user: users(:ana),
      country_code: "BR",
      locale: "pt-BR",
      properties: {},
      occurred_at: day.noon
    )
    PlatformEvent.create!(
      name: "event.created",
      user: users(:ana),
      country_code: "BR",
      locale: "pt-BR",
      properties: { event_id: 1 },
      occurred_at: day.noon + 1.hour
    )
  end

  it "aggregates counts for the day" do
    described_class.call(day)

    expect(DailyMetric.find_by(metric_on: day, metric_key: "dau_users").value.to_i).to eq(1)
    expect(DailyMetric.find_by(metric_on: day, metric_key: "event:user.signed_in").value.to_i).to eq(1)
    expect(DailyMetric.find_by(metric_on: day, metric_key: "country:BR").value.to_i).to eq(2)
    expect(DailyMetric.find_by(metric_on: day, metric_key: "locale:pt-BR").value.to_i).to eq(2)
  end

  it "is idempotent" do
    2.times { described_class.call(day) }

    expect(DailyMetric.where(metric_on: day).count).to eq(5)
  end
end
