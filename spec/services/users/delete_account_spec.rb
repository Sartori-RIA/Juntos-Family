# frozen_string_literal: true

require "rails_helper"

RSpec.describe Users::DeleteAccount do
  describe ".call" do
    it "removes organized events, nullifies guest participations, and anonymizes analytics" do
      user = create(:user)
      create(:event, user: user, title: "My Party")
      meet_event = create(:event, user: user, title: "Remote", remote: true)
      meet_event.update_columns(
        google_calendar_event_id: "cal-123",
        meet_auto_created: true,
        create_google_meet: true
      )
      other_organizer = create(:user)
      other_event = create(:event, user: other_organizer)
      guest_participant = create(:participant, event: other_event, email: user.email, user: user)
      platform_event = PlatformEvent.create!(
        name: "user.signed_in",
        occurred_at: Time.current,
        user: user
      )

      allow(GoogleCalendar::Sync).to receive(:before_destroy!).and_call_original

      result = described_class.call(user: user)

      expect(result).to be_success
      expect(User.exists?(user.id)).to be(false)
      expect(Event.exists?(meet_event.id)).to be(false)
      expect(Participant.exists?(guest_participant.id)).to be(true)
      expect(guest_participant.reload.user_id).to be_nil
      expect(platform_event.reload.user_id).to be_nil
      expect(GoogleCalendar::Sync).to have_received(:before_destroy!).twice
    end

    it "blocks admin accounts" do
      admin = create(:user, :admin)

      result = described_class.call(user: admin)

      expect(result).to be_failure
      expect(result.error_key).to eq(:admin_cannot_delete)
      expect(User.exists?(admin.id)).to be(true)
    end

    it "continues local deletion when Google Calendar cleanup fails" do
      user = create(:user)
      create(:event, user: user, google_calendar_event_id: "cal-456")

      allow(GoogleCalendar::Sync).to receive(:before_destroy!).and_raise(StandardError, "API down")
      allow(Rails.error).to receive(:report)

      result = described_class.call(user: user)

      expect(result).to be_success
      expect(User.exists?(user.id)).to be(false)
      expect(Rails.error).to have_received(:report).at_least(:once)
    end
  end
end
