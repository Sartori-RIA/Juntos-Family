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

  it "normalizes email" do
    participant = Participant.create!(event: events(:natal), name: "Maria", email: "  MARIA@Example.COM ")
    expect(participant.email).to eq("maria@example.com")
  end
end
