require "rails_helper"

RSpec.describe EventsHelper, type: :helper do
  describe "#event_status_label" do
    it "returns a translated label" do
      event = events(:natal)
      expect(helper.event_status_label(event)).to eq(I18n.t("events.status.pending_rsvps"))
    end
  end
end
