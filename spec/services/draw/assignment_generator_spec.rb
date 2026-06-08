require "rails_helper"

RSpec.describe DrawServices::AssignmentGenerator do
  let(:event) { events(:natal) }

  it "assigns each participant a unique receiver" do
    pairs = described_class.new(event).call

    givers = pairs.map { |pair| pair[:giver] }
    receivers = pairs.map { |pair| pair[:receiver] }

    expect(givers.map(&:id).sort).to eq(event.drawable_participants.pluck(:id).sort)
    expect(receivers.map(&:id).sort).to eq(event.drawable_participants.pluck(:id).sort)
    pairs.each do |pair|
      expect(pair[:giver].id).not_to eq(pair[:receiver].id)
    end
  end

  it "raises when there are not enough participants" do
    event.participants.where.not(id: participants(:guest).id).destroy_all

    expect {
      described_class.new(event.reload).call
    }.to raise_error(DrawServices::AssignmentGenerator::Error, "not_enough_participants")
  end
end
