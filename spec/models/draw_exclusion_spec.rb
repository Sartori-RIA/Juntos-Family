require "rails_helper"

RSpec.describe DrawExclusion, type: :model do
  subject(:exclusion) do
    build(:draw_exclusion, event: events(:natal), from_participant: participants(:guest),
                          to_participant: participants(:ana_participant))
  end

  it { is_expected.to belong_to(:event) }
  it { is_expected.to belong_to(:from_participant).class_name("Participant") }
  it { is_expected.to belong_to(:to_participant).class_name("Participant") }

  it "does not allow self-exclusion" do
    participant = participants(:guest)
    exclusion = DrawExclusion.new(
      event: events(:natal),
      from_participant: participant,
      to_participant: participant
    )

    expect(exclusion).not_to be_valid
  end

  it "requires participants to belong to the event" do
    exclusion = DrawExclusion.new(
      event: events(:natal),
      from_participant: participants(:bruno_guest),
      to_participant: participants(:guest)
    )

    expect(exclusion).not_to be_valid
    expect(exclusion.errors[:base]).to be_present
  end
end
