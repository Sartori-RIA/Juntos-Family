# frozen_string_literal: true

require "rails_helper"

RSpec.describe UserAvatarHelper, type: :helper do
  describe "#user_initials" do
    it "uses first and last name initials" do
      expect(helper.user_initials("Lucas Sartori")).to eq("LS")
    end

    it "uses up to two characters for a single name" do
      expect(helper.user_initials("Maria")).to eq("MA")
    end
  end

  describe "#user_avatar" do
    it "renders a rounded initials badge" do
      user = build(:user, name: "Lucas Sartori")
      html = helper.user_avatar(user)

      expect(html).to include("rounded-full")
      expect(html).to include("LS")
    end
  end
end
