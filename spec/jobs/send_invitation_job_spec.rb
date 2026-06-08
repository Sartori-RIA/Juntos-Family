require "rails_helper"

RSpec.describe SendInvitationJob, type: :job do
  let(:participant) { participants(:guest) }

  it "delivers the invitation email" do
    expect {
      described_class.perform_now(participant.id)
    }.to change { ActionMailer::Base.deliveries.size }.by(1)

    mail = ActionMailer::Base.deliveries.last
    expect(mail.to).to eq([ participant.email ])
    expect(mail.subject).to include(participant.event.title)
  end
end
