require "rails_helper"

RSpec.describe DrawExclusion, type: :model do
  it "does not allow self-exclusion" do
    participant = participants(:guest)
    exclusion = DrawExclusion.new(
      event: events(:natal),
      from_participant: participant,
      to_participant: participant
    )

    expect(exclusion).not_to be_valid
  end
end
