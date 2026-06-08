require "rails_helper"

RSpec.describe NotifyDrawJob, type: :job do
  let(:participant) { participants(:guest) }

  it "delivers the draw notification email" do
    expect {
      described_class.perform_now(participant.id)
    }.to change { ActionMailer::Base.deliveries.size }.by(1)

    mail = ActionMailer::Base.deliveries.last
    expect(mail.to).to eq([ participant.email ])
    expect(mail.subject).to include(participant.event.title)
  end

  it "does nothing when the participant no longer exists" do
    expect {
      described_class.perform_now(-1)
    }.not_to change { ActionMailer::Base.deliveries.size }
  end
end
