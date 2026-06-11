# frozen_string_literal: true

require "rails_helper"

RSpec.describe NotifyWishlistUpdateJob, type: :job do
  include ActiveJob::TestHelper

  around do |example|
    previous_cache = Rails.cache
    Rails.cache = ActiveSupport::Cache::MemoryStore.new
    example.run
  ensure
    Rails.cache = previous_cache
  end

  let(:event) { create(:event, :drawn) }
  let(:giver) { event.participants.find_by(email: "alice@example.com") }
  let(:receiver) { event.participants.find_by(email: "bob@example.com") }

  it "sends wishlist updated email to the giver" do
    enqueued_at = Time.current.to_f
    Rails.cache.write(Wishlists::NotifyUpdate.cache_key(giver.id, receiver.id), enqueued_at)

    expect {
      described_class.perform_now(giver.id, receiver.id, event.id, enqueued_at)
    }.to change { ActionMailer::Base.deliveries.size }.by(1)

    expect(ActionMailer::Base.deliveries.last.to).to eq([ giver.email ])
  end

  it "skips when a newer wishlist change was scheduled" do
    enqueued_at = 1.hour.ago.to_f
    Rails.cache.write(Wishlists::NotifyUpdate.cache_key(giver.id, receiver.id), Time.current.to_f)

    expect {
      described_class.perform_now(giver.id, receiver.id, event.id, enqueued_at)
    }.not_to change { ActionMailer::Base.deliveries.size }
  end
end
