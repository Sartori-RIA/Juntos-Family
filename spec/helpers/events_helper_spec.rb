require "rails_helper"

RSpec.describe EventsHelper, type: :helper do
  describe "#event_status_label" do
    it "returns a translated label" do
      event = events(:natal)
      expect(helper.event_status_label(event)).to eq(I18n.t("events.status.pending_rsvps"))
    end
  end

  describe "#event_status_badge" do
    it "renders a span with status classes" do
      html = helper.event_status_badge(events(:natal))
      expect(html).to include("span")
      expect(html).to include(I18n.t("events.status.pending_rsvps"))
    end
  end

  describe "#event_status_classes" do
    it "returns css classes for each status" do
      expect(helper.event_status_classes(:drawn)).to include("green")
      expect(helper.event_status_classes(:needs_organizer_action)).to include("red")
      expect(helper.event_status_classes(:needs_participants)).to include("stone")
    end
  end

  describe "#rsvp_status_badge" do
    it "renders translated RSVP labels" do
      html = helper.rsvp_status_badge(participants(:guest))
      expect(html).to include(I18n.t("models.participant.rsvp_status.pending"))
    end
  end
end
