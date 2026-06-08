require "rails_helper"

RSpec.describe User, type: :model do
  it "is valid with required attributes" do
    user = User.new(name: "Test", email: "test@example.com", password: "password123", password_confirmation: "password123")
    expect(user).to be_valid
  end

  it "requires unique email" do
    duplicate = User.new(name: "Other", email: users(:ana).email, password: "password123", password_confirmation: "password123")
    expect(duplicate).not_to be_valid
  end

  it "normalizes email" do
    user = User.create!(name: "Test", email: "  TEST@Example.COM ", password: "password123", password_confirmation: "password123")
    expect(user.email).to eq("test@example.com")
  end

  describe "#authenticate" do
    it "returns true for correct password" do
      user = users(:ana)
      expect(user.authenticate("password123")).to be_truthy
    end

    it "returns false for incorrect password" do
      user = users(:ana)
      expect(user.authenticate("wrong")).to be_falsey
    end
  end
end
