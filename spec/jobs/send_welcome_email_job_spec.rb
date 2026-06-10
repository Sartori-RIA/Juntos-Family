require "rails_helper"

RSpec.describe SendWelcomeEmailJob, type: :job do
  let(:user) { users(:bruno) }

  it "delivers the welcome email" do
    expect {
      described_class.perform_now(user.id)
    }.to change { ActionMailer::Base.deliveries.size }.by(1)

    mail = ActionMailer::Base.deliveries.last
    expect(mail.to).to eq([ user.email ])
    expect(mail.subject).to include(user.name)
  end

  it "does nothing when the user no longer exists" do
    expect {
      described_class.perform_now(-1)
    }.not_to change { ActionMailer::Base.deliveries.size }
  end
end
