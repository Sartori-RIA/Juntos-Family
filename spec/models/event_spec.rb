require "rails_helper"

RSpec.describe Event, type: :model do
  subject(:event) { build(:event, user: users(:ana)) }

  it { is_expected.to belong_to(:user) }
  it { is_expected.to have_many(:participants).dependent(:destroy) }
  it { is_expected.to have_many(:draw_exclusions).dependent(:destroy) }
  it { is_expected.to have_one(:draw).dependent(:destroy) }
  it { is_expected.to validate_presence_of(:title) }
  it { is_expected.to validate_presence_of(:event_on) }

  it "destroys participants when destroyed" do
    event = events(:natal)
    expect { event.destroy! }.to change(Participant, :count).by(-event.participants.count)
  end

  describe "#drawn?" do
    it "is false without a completed draw" do
      expect(events(:natal)).not_to be_drawn
    end

    it "is true when the draw is completed" do
      event = create(:event, :drawn)
      expect(event).to be_drawn
    end
  end

  describe "#drawable_participants" do
    it "excludes declined participants from the database" do
      event = events(:natal)
      participants(:guest).declined!

      expect(event.drawable_participants).not_to include(participants(:guest))
    end

    it "excludes declined participants when preloaded" do
      participants(:guest).declined!
      event = Event.includes(:participants).find(events(:natal).id)

      expect(event.drawable_participants).not_to include(participants(:guest))
    end
  end

  describe "#pending_rsvps_count" do
    it "counts pending participants from the database" do
      expect(events(:natal).pending_rsvps_count).to eq(1)
    end

    it "counts pending participants when preloaded" do
      event = Event.includes(:participants).find(events(:natal).id)
      expect(event.pending_rsvps_count).to eq(1)
    end
  end

  describe "#ready_to_draw?" do
    it "is false with fewer than two eligible participants" do
      event = create(:event)
      create(:participant, :confirmed, event: event)
      expect(event).not_to be_ready_to_draw
    end

    it "is true with enough eligible participants and no draw" do
      event = create(:event, :ready_to_draw)
      expect(event).to be_ready_to_draw
    end
  end

  describe "#organizer_status" do
    let(:event) { events(:natal) }

    it "returns pending_rsvps when invites are unanswered" do
      expect(event.organizer_status).to eq(:pending_rsvps)
    end

    it "returns ready_to_draw when everyone responded" do
      event.participants.update_all(rsvp_status: :confirmed)
      expect(event.organizer_status).to eq(:ready_to_draw)
    end

    it "returns needs_participants when fewer than two eligible" do
      event.participants.destroy_all
      create(:participant, :confirmed, event: event)
      expect(event.organizer_status).to eq(:needs_participants)
    end

    it "returns drawn when the draw is completed" do
      drawn = create(:event, :drawn)
      expect(drawn.organizer_status).to eq(:drawn)
    end
  end
end
