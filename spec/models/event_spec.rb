require "rails_helper"

RSpec.describe Event, type: :model do
  it "is valid with required attributes" do
    event = Event.new(user: users(:ana), title: "Birthday", event_on: Date.current)
    expect(event).to be_valid
  end

  it "requires title and date" do
    event = Event.new(user: users(:ana))
    expect(event).not_to be_valid
    expect(event.errors.attribute_names).to include(:title, :event_on)
  end

  it "destroys participants when destroyed" do
    event = events(:natal)
    expect { event.destroy! }.to change(Participant, :count).by(-event.participants.count)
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
  end
end
