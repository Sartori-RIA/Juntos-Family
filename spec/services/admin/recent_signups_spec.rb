require "rails_helper"

RSpec.describe Admin::RecentSignups do
  describe ".call" do
    it "returns the latest signups first" do
      newest = User.create!(name: "New User", email: "newest@example.com", password: "password123")

      signups = described_class.call

      expect(signups.first.email).to eq(newest.email)
      expect(signups.size).to be <= described_class::LIMIT
    end

    it "includes oauth status" do
      user = users(:ana)
      UserIdentity.create!(user: user, provider: UserIdentity::GOOGLE_PROVIDER, uid: "google-ana", email: user.email)

      signup = described_class.call.find { |row| row.email == user.email }

      expect(signup.oauth_only).to be(false)
    end
  end
end
