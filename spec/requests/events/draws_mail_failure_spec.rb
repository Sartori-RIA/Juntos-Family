require "rails_helper"

RSpec.describe "Events::Draws mail failures", type: :request do
  include ActiveJob::TestHelper

  let(:user) { users(:ana) }
  let(:event) { events(:natal) }

  before do
    sign_in_as user
    event.participants.update_all(rsvp_status: Participant.rsvp_statuses[:confirmed])
    allow(NotifyDrawJob).to receive(:perform_later).and_raise(Errno::ECONNREFUSED)
  end

  it "completes the draw and surfaces an SMTP error message" do
    expect {
      post event_draw_path(event)
    }.to change(Draw, :count).by(1)

    expect(response).to redirect_to(event_path(event))
    expect(flash[:alert]).to eq(I18n.t("events.draws.create.notify_failed"))
  end
end
