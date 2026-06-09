# frozen_string_literal: true

require "rails_helper"

RSpec.describe Users::GoogleCalendarAuthorizer do
  let(:user) { create(:user) }

  def auth_for(email: user.email, **options)
    mock_google_calendar_oauth(email:, **options)
    OmniAuth.config.mock_auth[:google_calendar]
  end

  before do
    create(:user_identity, user: user, email: user.email, uid: "google-uid")
  end

  it "stores encrypted calendar credentials" do
    auth = auth_for

    result = described_class.call(user: user, auth: auth)

    expect(result).to be_success
    credential = user.reload.google_calendar_credential
    expect(credential.access_token).to eq("access-token")
    expect(credential.refresh_token).to eq("refresh-token")
  end

  it "rejects when Google is not linked" do
    user.user_identities.destroy_all

    result = described_class.call(user: user, auth: auth_for)

    expect(result).to be_failure
    expect(result.error_key).to eq(:not_linked)
  end

  it "rejects email mismatch" do
    result = described_class.call(user: user, auth: auth_for(email: "other@example.com"))

    expect(result).to be_failure
    expect(result.error_key).to eq(:email_mismatch)
  end
end
