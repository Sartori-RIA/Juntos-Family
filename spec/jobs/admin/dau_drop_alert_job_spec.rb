require "rails_helper"

RSpec.describe Admin::DauDropAlertJob, type: :job do
  include ActiveJob::TestHelper

  it "sends mail when DAU drops below threshold" do
    day = Date.yesterday
    DailyMetric.create!(metric_on: day, metric_key: "dau_users", value: 1)
    (1..7).each do |offset|
      DailyMetric.create!(metric_on: day - offset.days, metric_key: "dau_users", value: 10)
    end

    allow(ENV).to receive(:[]).and_call_original
    allow(ENV).to receive(:[]).with("ADMIN_ALERT_EMAIL").and_return("ops@example.com")
    allow(ENV).to receive(:fetch).and_call_original
    allow(ENV).to receive(:fetch).with("ADMIN_DAU_DROP_THRESHOLD", "0.5").and_return("0.5")

    expect {
      described_class.perform_now
    }.to change { ActionMailer::Base.deliveries.size }.by(1)
  end
end
