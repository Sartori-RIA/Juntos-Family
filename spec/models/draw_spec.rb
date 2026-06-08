require "rails_helper"

RSpec.describe Draw, type: :model do
  let(:event) { create(:event) }

  subject(:draw) { build(:draw, event: event) }

  it { is_expected.to belong_to(:event) }
  it { is_expected.to have_many(:assignments).class_name("DrawAssignment").dependent(:destroy) }

  it "validates unique event_id" do
    create(:draw, event: event)
    expect(draw).not_to be_valid
    expect(draw.errors[:event_id]).to be_present
  end

  describe "#completed?" do
    it "is false without completed_at" do
      expect(draw).not_to be_completed
    end

    it "is true when completed_at is set" do
      draw.completed_at = Time.current
      expect(draw).to be_completed
    end
  end

  describe "#complete!" do
    it "sets completed_at" do
      draw.save!
      expect { draw.complete! }.to change(draw, :completed_at).from(nil)
    end
  end
end
