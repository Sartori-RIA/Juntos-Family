require "rails_helper"

RSpec.describe DrawAssignment, type: :model do
  it { is_expected.to belong_to(:draw) }
  it { is_expected.to belong_to(:giver).class_name("Participant") }
  it { is_expected.to belong_to(:receiver).class_name("Participant") }

  it "is valid with giver and receiver on the same event" do
    assignment = build(:draw_assignment)
    expect(assignment).to be_valid
  end
end
