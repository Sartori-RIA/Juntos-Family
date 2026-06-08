require "rails_helper"

RSpec.describe "Events::Draws", type: :request do
  include ActiveJob::TestHelper

  let(:user) { users(:ana) }
  let(:event) { events(:natal) }

  describe "POST /events/:event_id/draw" do
    it "creates assignments and notifies participants" do
      sign_in_as user
      ActionMailer::Base.deliveries.clear

      expect {
        perform_enqueued_jobs do
          post event_draw_path(event)
        end
      }.to change(Draw, :count).by(1)
        .and change(DrawAssignment, :count).by(2)

      expect(response).to redirect_to(event_path(event))
      expect(event.reload.drawn?).to be(true)
      expect(ActionMailer::Base.deliveries.size).to eq(2)
      expect(ActionMailer::Base.deliveries).to all(have_attributes(to: [ be_a(String) ]))
      expect(ActionMailer::Base.deliveries.map(&:subject)).to all(include(event.title))
    end

    it "does not run twice" do
      sign_in_as user
      post event_draw_path(event)

      expect {
        post event_draw_path(event)
      }.not_to change(Draw, :count)

      expect(response).to redirect_to(event_path(event))
    end
  end
end
