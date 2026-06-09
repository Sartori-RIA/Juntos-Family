require "rails_helper"

RSpec.describe Events::MeetingUrlValidator do
  it "accepts Google Meet links" do
    validator = described_class.new("https://meet.google.com/abc-defg-hij")

    expect(validator).to be_valid
  end

  it "accepts Zoom links" do
    validator = described_class.new("https://us02web.zoom.us/j/123456789")

    expect(validator).to be_valid
  end

  it "rejects non-HTTPS URLs" do
    validator = described_class.new("http://meet.google.com/abc-defg-hij")

    expect(validator).not_to be_valid
    expect(validator.error_key).to eq(:blocked_scheme)
  end

  it "rejects unsupported hosts" do
    validator = described_class.new("https://example.com/meeting")

    expect(validator).not_to be_valid
    expect(validator.error_key).to eq(:blocked_host)
  end
end
