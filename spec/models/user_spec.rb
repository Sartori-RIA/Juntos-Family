require "rails_helper"

RSpec.describe User, type: :model do
  subject(:user) { build(:user) }

  it { is_expected.to have_many(:events).dependent(:destroy) }
  it { is_expected.to have_many(:participants).dependent(:nullify) }
  it { is_expected.to validate_presence_of(:name) }

  it "is valid with required attributes" do
    expect(user).to be_valid
  end

  it "requires unique email" do
    create(:user, email: "duplicate@example.com")
    duplicate = build(:user, email: "duplicate@example.com")
    expect(duplicate).not_to be_valid
  end

  it "normalizes email" do
    user = create(:user, email: "  TEST@Example.COM ")
    expect(user.email).to eq("test@example.com")
  end

  describe "#valid_password?" do
    it "returns true for correct password" do
      user = create(:user)
      expect(user.valid_password?("password123")).to be true
    end

    it "returns false for incorrect password" do
      user = create(:user)
      expect(user.valid_password?("wrong")).to be false
    end
  end
end
