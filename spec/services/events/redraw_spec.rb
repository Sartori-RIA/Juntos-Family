# frozen_string_literal: true

require "rails_helper"

RSpec.describe Events::Redraw do
  include ActiveJob::TestHelper

  let(:event) do
    ev = create(:event, event_on: 1.month.from_now.to_date)
    4.times { |i| create(:participant, :confirmed, event: ev, name: "P#{i}", email: "redraw#{i}@example.com") }
    ev
  end

  before do
    draw = create(:draw, event: event)
    pairs = DrawServices::AssignmentGenerator.new(event).call
    pairs.each { |pair| draw.assignments.create!(giver: pair[:giver], receiver: pair[:receiver]) }
    draw.complete!
    event.participants.second.update!(post_draw_declined_at: Time.current, rsvp_status: :declined)
  end

  it "rebuilds assignments and clears post-draw flags" do
    described_class.new(event.reload).call

    expect(event.draw.assignments.count).to eq(event.drawable_participants.size)
    expect(event.participants.where.not(post_draw_declined_at: nil)).to be_empty
    expect(NotifyPairReassignmentJob).to have_been_enqueued
  end
end
