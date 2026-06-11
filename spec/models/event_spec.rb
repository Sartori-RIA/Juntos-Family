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

  describe "participant limits" do
    it "reports when the participant cap is reached" do
      event = create(:event)
      Event::MAX_PARTICIPANTS.times do |index|
        create(:participant, event: event, email: "max#{index}@example.com")
      end

      expect(event).to be_participant_limit_reached
      expect(event).not_to be_can_add_participant
    end
  end

  describe "#ready_to_exclude?" do
    it "is false with fewer than two eligible participants" do
      event = create(:event)
      create(:participant, :confirmed, event: event)
      expect(event).not_to be_ready_to_exclude
    end

    it "is false when only one participant is eligible" do
      event = create(:event)
      create(:participant, :confirmed, event: event)
      create(:participant, :declined, event: event)
      expect(event).not_to be_ready_to_exclude
    end

    it "is true with at least two eligible participants" do
      event = create(:event, :ready_to_draw)
      expect(event).to be_ready_to_exclude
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

    it "returns needs_organizer_action after a post-draw decline" do
      drawn = create(:event, :drawn)
      drawn.participants.first.update!(post_draw_declined_at: Time.current, rsvp_status: :declined)

      expect(drawn.organizer_status).to eq(:needs_organizer_action)
      expect(drawn).to be_needs_organizer_action
    end
  end

  describe "gift_budget_max validation" do
    it "rejects values above the decimal column limit" do
      event.gift_budget_max = 100_000_000

      expect(event).not_to be_valid
      expect(event.errors[:gift_budget_max]).to be_present
    end
  end

  describe "cover attachment" do
    include ActionDispatch::TestProcess::FixtureFile

    let(:event) { create(:event) }

    it "accepts a valid cover image on save" do
      event.cover = fixture_file_upload("cover.png", "image/png")

      expect(event).to be_valid
      event.save!
      expect(event.cover).to be_attached
    end

    it "rejects invalid cover uploads" do
      event.cover = fixture_file_upload("not-image.txt", "image/png")

      expect(event).not_to be_valid
      expect(event.errors[:cover]).to be_present
      expect(event.cover).not_to be_attached
    end

    it "keeps an existing cover when a new invalid upload is rejected" do
      event.cover = fixture_file_upload("cover.png", "image/png")
      event.save!

      event.cover = fixture_file_upload("not-image.txt", "image/png")

      expect(event).not_to be_valid
      expect(event.reload.cover).to be_attached
    end
  end
end
