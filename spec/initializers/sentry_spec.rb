require "rails_helper"

RSpec.describe "Sentry configuration" do
  it "does not initialize without SENTRY_DSN in test" do
    expect(Sentry.get_current_client).to be_nil
  end

  it "loads the sentry initializer without error" do
    expect { load Rails.root.join("config/initializers/sentry.rb") }.not_to raise_error
  end
end
