# frozen_string_literal: true

require "rails_helper"

RSpec.describe Users::EventEntitlement do
  let(:user) { users(:ana) }

  around do |example|
    original = ENV["EVENT_LIMIT_DISABLED"]
    ENV.delete("EVENT_LIMIT_DISABLED")
    example.run
    ENV["EVENT_LIMIT_DISABLED"] = original
  end

  describe "#can_create_event?" do
    it "allows creation below the limit" do
      expect(described_class.new(user).can_create_event?).to be(true)
    end

    it "denies creation at the active event limit" do
      2.times { create(:event, user: user) }

      expect(described_class.new(user).can_create_event?).to be(false)
    end

    it "allows creation again after deleting an event" do
      2.times { create(:event, user: user) }
      user.events.order(:id).last.destroy!

      expect(described_class.new(user).can_create_event?).to be(true)
    end

    it "bypasses the limit for admins" do
      admin = users(:admin)
      3.times { create(:event, user: admin) }

      expect(described_class.new(admin).can_create_event?).to be(true)
    end

    it "bypasses the limit when EVENT_LIMIT_DISABLED is set" do
      ENV["EVENT_LIMIT_DISABLED"] = "1"
      3.times { create(:event, user: user) }

      expect(described_class.new(user).can_create_event?).to be(true)
    end
  end

  describe "#remaining_slots" do
    it "returns remaining active slots" do
      entitlement = described_class.new(user)

      expect(entitlement.remaining_slots).to eq(2)
    end
  end
end
