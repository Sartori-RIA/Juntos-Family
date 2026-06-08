require "rails_helper"

RSpec.describe DrawServices::ExclusionRules do
  describe ".add_couple" do
    let(:event) { events(:natal) }
    let(:participant_a) { participants(:guest) }
    let(:participant_b) { participants(:ana_participant) }

    it "creates mutual exclusions" do
      expect {
        described_class.add_couple(event, participant_a, participant_b)
      }.to change(DrawExclusion, :count).by(2)

      expect(event.draw_exclusions).to exist(from_participant: participant_a, to_participant: participant_b)
      expect(event.draw_exclusions).to exist(from_participant: participant_b, to_participant: participant_a)
    end

    it "is idempotent for the same couple" do
      described_class.add_couple(event, participant_a, participant_b)

      expect {
        described_class.add_couple(event, participant_a, participant_b)
      }.not_to change(DrawExclusion, :count)
    end
  end
end
