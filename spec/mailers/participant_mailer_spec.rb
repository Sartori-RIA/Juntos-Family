require "rails_helper"

RSpec.describe ParticipantMailer, type: :mailer do
  let(:participant) { participants(:guest) }
  let(:event) { participant.event }

  shared_examples "branded transactional email" do
    it "renders multipart html and text" do
      expect(mail.html_part).to be_present
      expect(mail.text_part).to be_present
    end

    it "includes branded layout in the html part" do
      html = mail.html_part.body.decoded

      expect(html).to include("mailer-button")
      expect(html).to include(MailerHelper::MAILER_PRIMARY_COLOR)
      expect(html).to include("icon.png")
      expect(html).to include(I18n.t("app.name"))
    end

    it "includes contextual footer reason in the html part" do
      expect(mail.html_part.body.decoded).to include(I18n.t("mailers.shared.footer.sent_by", app: I18n.t("app.name")))
    end
  end

  describe "#invitation" do
    let(:mail) { described_class.invitation(participant) }

    include_examples "branded transactional email"

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end

    it "includes the invite link" do
      expect(mail.body.encoded).to include(participant.invite_token)
    end

    it "includes the invite link as a button in html" do
      expect(mail.html_part.body.decoded).to include(invite_url(participant.invite_token))
    end
  end

  describe "#draw_notification" do
    let(:mail) { described_class.draw_notification(participant) }

    include_examples "branded transactional email"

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

    include_examples "branded transactional email"

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end
  end

  describe "#wishlist_updated" do
    let(:drawn) { create(:event, :drawn) }
    let(:giver) { drawn.participants.find_by(email: "alice@example.com") }
    let(:receiver) { drawn.participants.find_by(email: "bob@example.com") }
    let(:mail) { described_class.wishlist_updated(giver, receiver, drawn) }

    include_examples "branded transactional email"

    it "emails the giver with invite link" do
      expect(mail.to).to eq([ giver.email ])
      expect(mail.body.encoded).to include(giver.invite_token)
    end
  end

  describe "#event_reminder" do
    let(:mail) { described_class.event_reminder(participant) }

    include_examples "branded transactional email"

    it "renders the headers" do
      expect(mail.to).to eq([ participant.email ])
      expect(mail.subject).to include(event.title)
    end
  end
end
