require "rails_helper"

RSpec.describe Users::GoogleOauthCallback do
  def auth_hash(email:, uid: "123", name: "Test User", verified: true)
    OmniAuth::AuthHash.new(
      provider: UserIdentity::GOOGLE_PROVIDER,
      uid: uid,
      info: { email: email, name: name, email_verified: verified }
    )
  end

  it "creates a user and identity for a new email" do
    result = described_class.call(auth: auth_hash(email: "new@example.com"))

    expect(result).to be_success
    expect(result.user.email).to eq("new@example.com")
    expect(result.user.user_identities.find_by(provider: UserIdentity::GOOGLE_PROVIDER, uid: "123")).to be_present
  end

  it "signs in an existing identity" do
    user = create(:user, email: "linked@example.com")
    create(:user_identity, user: user, uid: "existing-uid")

    result = described_class.call(auth: auth_hash(email: "linked@example.com", uid: "existing-uid"))

    expect(result).to be_success
    expect(result.user).to eq(user)
  end

  it "requires linking when email already exists" do
    user = create(:user, email: "existing-link@example.com")

    result = described_class.call(auth: auth_hash(email: "existing-link@example.com", uid: "new-uid"))

    expect(result).to be_link_required
    expect(result.user).to eq(user)
  end

  it "rejects unverified emails" do
    result = described_class.call(auth: auth_hash(email: "bad@example.com", verified: false))

    expect(result).to be_failure
    expect(result.error_key).to eq(:email_not_verified)
  end
end
