require "rails_helper"

RSpec.describe PlatformAnalytics do
  before do
    Rails.application.config.x.platform_analytics_enabled_in_test = true
  end

  after do
    Rails.application.config.x.platform_analytics_enabled_in_test = false
  end

  it "creates a platform event" do
    user = users(:ana)

    expect {
      described_class.track("user.signed_in", user: user, country_code: "BR", locale: "pt-BR")
    }.to change(PlatformEvent, :count).by(1)
  end

  it "is a no-op in test by default" do
    Rails.application.config.x.platform_analytics_enabled_in_test = false

    expect {
      described_class.track("user.signed_in", user: users(:ana))
    }.not_to change(PlatformEvent, :count)
  end
end
