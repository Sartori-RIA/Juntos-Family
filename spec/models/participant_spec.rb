require "rails_helper"

RSpec.describe Participant, type: :model do
  it "is valid without linked user" do
    participant = Participant.new(event: events(:natal), name: "Maria", email: "maria@example.com")
    expect(participant).to be_valid
    expect(participant).to be_pending
  end

  it "requires unique email per event" do
    participant = Participant.new(
      event: events(:natal),
      name: "Ana",
      email: participants(:ana_participant).email
    )
    expect(participant).not_to be_valid
  end

  it "generates invite token on create" do
    participant = Participant.create!(event: events(:natal), name: "Maria", email: "maria@example.com")
    expect(participant.invite_token).to be_present
  end

  it "creates a wishlist on create" do
    participant = Participant.create!(event: events(:natal), name: "Pedro", email: "pedro@example.com")
    expect(participant.wishlist).to be_present
  end
end
