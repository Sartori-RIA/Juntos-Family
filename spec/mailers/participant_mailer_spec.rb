require "rails_helper"

RSpec.describe ParticipantMailer, type: :mailer do
  let(:participant) { participants(:guest) }
  let(:event) { participant.event }

  describe "#invitation" do
    let(:mail) { described_class.invitation(participant) }

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end

    it "includes the invite link" do
      expect(mail.body.encoded).to include(participant.invite_token)
    end
  end

  describe "#draw_notification" do
    let(:mail) { described_class.draw_notification(participant) }

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end

    it "includes the invite link to see the assignment" do
      expect(mail.body.encoded).to include(participant.invite_token)
    end
  end

  describe "#rsvp_reminder" do
    let(:mail) { described_class.rsvp_reminder(participant) }

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end
  end

  describe "#event_reminder" do
    let(:mail) { described_class.event_reminder(participant) }

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end
  end
end
