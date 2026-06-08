require "rails_helper"

RSpec.describe Participant, type: :model do
  subject(:participant) { build(:participant, event: events(:natal)) }

  it { is_expected.to belong_to(:event) }
  it { is_expected.to belong_to(:user).optional }
  it { is_expected.to have_one(:wishlist).dependent(:destroy) }
  it { is_expected.to validate_presence_of(:name) }
  it { is_expected.to validate_presence_of(:email) }

  it "is valid without linked user" do
    expect(participant).to be_valid
    expect(participant).to be_pending
  end

  it "requires unique email per event" do
    duplicate = build(:participant, event: events(:natal), email: participants(:guest).email)
    expect(duplicate).not_to be_valid
  end

  it "generates invite token on create" do
    participant = create(:participant, event: events(:natal))
    expect(participant.invite_token).to be_present
  end

  it "creates a wishlist on create" do
    participant = create(:participant, event: events(:natal))
    expect(participant.wishlist).to be_present
  end

  it "normalizes email on save" do
    participant = create(:participant, event: events(:natal), email: "  Mixed@Example.COM ")
    expect(participant.email).to eq("mixed@example.com")
  end

  describe "#invite_url" do
    it "builds an invite URL with the token" do
      participant = participants(:guest)
      expect(participant.invite_url).to include(participant.invite_token)
      expect(participant.invite_url).to include("/invites/")
    end
  end

  describe "#rsvp_responded?" do
    it "is false while pending" do
      expect(participants(:guest)).not_to be_rsvp_responded
    end

    it "is true after confirmation" do
      participants(:guest).confirmed!
      expect(participants(:guest)).to be_rsvp_responded
    end
  end
end
