# frozen_string_literal: true

require "rails_helper"

RSpec.describe Events::ChainRepair do
  include ActiveJob::TestHelper

  def create_three_person_draw
    event = create(:event, event_on: 1.month.from_now.to_date)
    participants = 3.times.map do |i|
      create(:participant, :confirmed, event: event, name: "P#{i}", email: "chain#{i}@example.com")
    end
    draw = create(:draw, :completed, event: event)
    pairs = [
      [ participants[0], participants[1] ],
      [ participants[1], participants[2] ],
      [ participants[2], participants[0] ]
    ]
    pairs.each { |giver, receiver| create(:draw_assignment, draw: draw, giver: giver, receiver: receiver) }
    [ event, participants ]
  end

  it "skips the declined participant in a three-person cycle" do
    event, participants = create_three_person_draw
    declined = participants[2]
    declined.update!(rsvp_status: :declined, post_draw_declined_at: Time.current)

    described_class.new(event).call

    draw = event.draw.reload
    expect(draw.assignments.find_by(giver: participants[0]).receiver).to eq(participants[1])
    expect(draw.assignments.find_by(giver: participants[1]).receiver).to eq(participants[0])
    expect(draw.assignments.find_by(giver: declined)).to be_nil
    expect(event.reload).not_to be_needs_organizer_action
    expect(NotifyPairReassignmentJob).to have_been_enqueued
  end

  it "rejects repairs that violate exclusions" do
    event, participants = create_three_person_draw
    declined = participants[2]
    declined.update!(rsvp_status: :declined, post_draw_declined_at: Time.current)
    create(:draw_exclusion, event: event, from_participant: participants[1], to_participant: participants[0])

    expect {
      described_class.new(event).call
    }.to raise_error(Events::ChainRepair::Error, "excluded_pair")
  end
end
