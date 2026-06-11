# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Post-draw notifications", type: :request do
  include ActiveJob::TestHelper

  let(:organizer) { create(:user) }
  let(:event) { create(:event, :drawn, user: organizer, event_on: 1.month.from_now.to_date) }
  let(:receiver) { event.participants.find_by(email: "bob@example.com") }
  let(:giver) { event.participants.find_by(email: "alice@example.com") }

  before { sign_in_as organizer }

  describe "wishlist updates (06a)" do
    it "schedules notification when receiver updates wishlist after draw" do
      item = receiver.wishlist.items.build(description: "Livro")

      expect {
        item.save!
      }.to have_enqueued_job(NotifyWishlistUpdateJob)
    end

    it "does not notify another giver for a different token" do
      other_event = create(:event, :drawn, user: organizer)
      other_receiver = other_event.participants.find_by(email: "bob@example.com")

      expect {
        other_receiver.wishlist.items.create!(description: "Outro item")
      }.to have_enqueued_job(NotifyWishlistUpdateJob).with(
        other_event.participants.find_by(email: "alice@example.com").id,
        other_receiver.id,
        other_event.id,
        anything
      )
    end
  end

  describe "RSVP decline (06b)" do
    it "shows organizer action badge after post-draw decline" do
      giver.update!(rsvp_status: :confirmed)
      receiver.update!(rsvp_status: :confirmed)

      patch invite_update_path(receiver.invite_token), params: { participant: { rsvp_status: "declined" } }

      get event_path(event)
      expect(response.body).to include(I18n.t("events.status.needs_organizer_action"))
      expect(response.body).to include(I18n.t("events.organizer_action_banner.title"))
    end

    it "shows both reassignment options when the event is within 7 days" do
      event.update!(event_on: 3.days.from_now.to_date)
      receiver.update!(rsvp_status: :confirmed)
      receiver.update!(post_draw_declined_at: Time.current, rsvp_status: :declined)

      get event_path(event)

      expect(response.body).to include(I18n.t("events.organizer_action_banner.chain_repair_submit"))
      expect(response.body).to include(I18n.t("events.organizer_action_banner.redraw_submit"))
      expect(response.body).to include(I18n.t("events.organizer_action_banner.redraw_hint_soon"))
    end
  end

  describe "draw reassignment (06c)" do
    def four_person_event!
      event = create(:event, user: organizer, event_on: 1.month.from_now.to_date)
      participants = 4.times.map do |i|
        create(:participant, :confirmed, event: event, name: "P#{i}", email: "draw#{i}@example.com")
      end
      draw = create(:draw, :completed, event: event)
      [
        [ participants[0], participants[1] ],
        [ participants[1], participants[2] ],
        [ participants[2], participants[3] ],
        [ participants[3], participants[0] ]
      ].each { |g, r| create(:draw_assignment, draw: draw, giver: g, receiver: r) }
      [ event, participants ]
    end

    it "dismisses organizer action" do
      receiver.update!(post_draw_declined_at: Time.current, rsvp_status: :declined)

      post dismiss_event_draw_reassignment_path(event)

      expect(response).to redirect_to(event_path(event))
      expect(event.reload).not_to be_needs_organizer_action
    end

    it "redraws pairs when enough time remains" do
      event, participants = four_person_event!
      participants[1].update!(post_draw_declined_at: Time.current, rsvp_status: :declined)

      post redraw_event_draw_reassignment_path(event)

      expect(response).to redirect_to(event_path(event))
      expect(event.reload.draw.assignments.count).to eq(3)
    end

    it "repairs the chain without revealing pairs to the organizer" do
      event, participants = four_person_event!
      declined = participants[2]
      declined.update!(post_draw_declined_at: Time.current, rsvp_status: :declined)

      post chain_repair_event_draw_reassignment_path(event)

      expect(response).to redirect_to(event_path(event))
      draw = event.reload.draw
      expect(draw.assignments.find_by(giver: participants[1]).receiver).to eq(participants[3])
      expect(draw.assignments.find_by(giver: declined)).to be_nil
      expect(event).not_to be_needs_organizer_action
    end
  end
end
