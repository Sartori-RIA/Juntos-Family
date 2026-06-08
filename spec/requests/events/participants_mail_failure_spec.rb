require "rails_helper"

RSpec.describe "Events::Participants mail failures", type: :request do
  let(:user) { users(:ana) }
  let(:event) { events(:natal) }
  let(:participant) { participants(:guest) }

  before do
    sign_in_as user
    allow(SendInvitationJob).to receive(:perform_later).and_raise(Errno::ECONNREFUSED)
  end

  it "surfaces an SMTP error message" do
    post send_invite_event_participant_path(event, participant)

    expect(response).to redirect_to(event_path(event))
    expect(flash[:alert]).to eq(I18n.t("events.participants.send_invite.invite_failed"))
  end
end
