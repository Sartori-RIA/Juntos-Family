require "rails_helper"
require "cancan/matchers"

RSpec.describe Ability do
  subject(:ability) { described_class.new(user, participant: guest) }

  let(:user) { nil }
  let(:guest) { nil }

  describe "anonymous" do
    it "grants no permissions" do
      expect(ability).not_to be_able_to(:read, events(:natal))
      expect(ability).not_to be_able_to(:create, Event.new)
    end
  end

  describe "organizer" do
    let(:user) { users(:ana) }
    let(:own_event) { events(:natal) }
    let(:other_event) { events(:bruno_bbq) }

    it "manages own events" do
      expect(ability).to be_able_to(:manage, own_event)
    end

    it "does not manage other users events" do
      expect(ability).not_to be_able_to(:manage, other_event)
    end

    it "does not access admin dashboard by default" do
      expect(ability).not_to be_able_to(:manage, :admin_dashboard)
    end

    it "manages participants on own events" do
      expect(ability).to be_able_to(:manage, participants(:guest))
    end

    it "does not manage participants on other events" do
      expect(ability).not_to be_able_to(:manage, participants(:bruno_guest))
    end

    it "can create new events" do
      expect(ability).to be_able_to(:create, Event.new)
    end

    it "cannot create events when at the active event limit" do
      2.times { create(:event, user: user) }

      expect(ability).not_to be_able_to(:create, Event.new)
    end
  end

  describe "guest via invite token" do
    let(:guest) { participants(:guest) }

    it "reads and updates own participant record" do
      expect(ability).to be_able_to(:read, guest)
      expect(ability).to be_able_to(:update, guest)
    end

    it "does not access other participants" do
      expect(ability).not_to be_able_to(:read, participants(:ana_participant))
      expect(ability).not_to be_able_to(:update, participants(:ana_participant))
    end

    it "manages own wishlist items" do
      wishlist = wishlists(:guest_wishlist)
      item = wishlist.items.build(url: "https://example.com/gift")

      expect(ability).to be_able_to(:manage, wishlist)
      expect(ability).to be_able_to(:manage, item)
    end
  end

  describe "logged-in invitee opening invite link" do
    let(:user) { users(:bruno) }
    let(:guest) { participants(:guest) }

    before do
      guest.update!(email: user.email)
    end

    it "keeps guest token permissions alongside organizer permissions" do
      expect(ability).to be_able_to(:read, guest)
      expect(ability).to be_able_to(:update, guest)
      expect(ability).to be_able_to(:create, Event.new)
    end
  end

  describe "invitee" do
    let(:user) { users(:bruno) }
    let(:guest) { participants(:guest) }

    before do
      guest.update!(user: user)
    end

    it "reads linked events without managing them" do
      expect(ability).to be_able_to(:read, guest.event)
      expect(ability).not_to be_able_to(:manage, guest.event)
    end

    it "updates own participant record" do
      expect(ability).to be_able_to(:update, guest)
    end

    it "can open the my invites dashboard" do
      expect(ability).to be_able_to(:read, :my_invites)
    end
  end

  describe "admin" do
    let(:user) { users(:admin) }

    it "accesses admin dashboard" do
      expect(ability).to be_able_to(:manage, :admin_dashboard)
    end
  end
end
