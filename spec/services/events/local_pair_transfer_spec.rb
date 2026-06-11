# frozen_string_literal: true

require "rails_helper"

RSpec.describe Events::LocalPairTransfer do
  include ActiveJob::TestHelper

  def create_four_person_draw
    event = create(:event, event_on: 1.month.from_now.to_date)
    participants = 4.times.map do |i|
      create(:participant, :confirmed, event: event, name: "P#{i}", email: "p#{i}@example.com")
    end
    draw = create(:draw, :completed, event: event)
    pairs = [
      [ participants[0], participants[1] ],
      [ participants[1], participants[2] ],
      [ participants[2], participants[3] ],
      [ participants[3], participants[0] ]
    ]
    pairs.each { |giver, receiver| create(:draw_assignment, draw: draw, giver: giver, receiver: receiver) }
    [ event, participants ]
  end

  it "reassigns pairs when replacing a declined participant" do
    event, participants = create_four_person_draw
    declined = participants[1]
    replacement = participants[3]
    declined.update!(rsvp_status: :declined, post_draw_declined_at: Time.current)

    described_class.new(event, declined: declined, replacement: replacement).call

    draw = event.draw.reload
    expect(draw.assignments.find_by(giver: participants[0]).receiver).to eq(replacement)
    expect(draw.assignments.find_by(giver: replacement).receiver).to eq(participants[2])
    expect(declined.reload.post_draw_declined_at).to be_nil
    expect(NotifyPairReassignmentJob).to have_been_enqueued
  end

  it "rejects excluded pairs" do
    event, participants = create_four_person_draw
    declined = participants[1]
    replacement = participants[3]
    declined.update!(rsvp_status: :declined, post_draw_declined_at: Time.current)
    create(:draw_exclusion, event: event, from_participant: participants[0], to_participant: replacement)

    expect {
      described_class.new(event, declined: declined, replacement: replacement).call
    }.to raise_error(Events::LocalPairTransfer::Error, "excluded_pair")
  end
end
