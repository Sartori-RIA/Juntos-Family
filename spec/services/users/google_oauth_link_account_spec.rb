require "rails_helper"

RSpec.describe Users::GoogleOauthLinkAccount do
  def auth_hash(email:, uid: "123", verified: true)
    OmniAuth::AuthHash.new(
      provider: UserIdentity::GOOGLE_PROVIDER,
      uid: uid,
      info: { email: email, name: "Test User", email_verified: verified }
    )
  end

  let(:user) { create(:user, email: "maria@example.com") }

  it "links Google when emails match" do
    result = described_class.call(user: user, auth: auth_hash(email: "maria@example.com", uid: "google-1"))

    expect(result).to be_success
    expect(user.reload.google_linked?).to be(true)
  end

  it "rejects email mismatch" do
    result = described_class.call(user: user, auth: auth_hash(email: "other@example.com"))

    expect(result).to be_failure
    expect(result.error_key).to eq(:email_mismatch)
  end

  it "rejects when already linked" do
    create(:user_identity, user: user, uid: "existing")

    result = described_class.call(user: user, auth: auth_hash(email: "maria@example.com", uid: "new-uid"))

    expect(result).to be_failure
    expect(result.error_key).to eq(:already_linked)
  end

  it "rejects when uid is taken" do
    other = create(:user, email: "other@example.com")
    create(:user_identity, user: other, uid: "taken-uid")

    result = described_class.call(user: user, auth: auth_hash(email: "maria@example.com", uid: "taken-uid"))

    expect(result).to be_failure
    expect(result.error_key).to eq(:uid_taken)
  end
end
