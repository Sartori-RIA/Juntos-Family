require "rails_helper"

RSpec.describe UserMailer, type: :mailer do
  let(:user) { users(:bruno) }

  describe "#welcome" do
    let(:mail) { described_class.welcome(user) }

    it "renders the headers" do
      expect(mail.to).to eq([ user.email ])
      expect(mail.subject).to include(user.name)
    end

    it "renders multipart html and text" do
      expect(mail.html_part).to be_present
      expect(mail.text_part).to be_present
    end

    it "includes branded layout and CTA in the html part" do
      html = mail.html_part.body.decoded

      expect(html).to include("mailer-button")
      expect(html).to include(MailerHelper::MAILER_PRIMARY_COLOR)
      expect(html).to include(new_event_url)
      expect(html).to include(I18n.t("mailers.shared.footer_reason.welcome"))
    end

    it "includes the create event link in the text part" do
      expect(mail.text_part.body.decoded).to include(new_event_url)
    end
  end
end
