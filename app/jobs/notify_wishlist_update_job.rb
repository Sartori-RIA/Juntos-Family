# frozen_string_literal: true

class NotifyWishlistUpdateJob < ApplicationJob
  queue_as :default

  def perform(giver_id, receiver_id, event_id, enqueued_at)
    key = Wishlists::NotifyUpdate.cache_key(giver_id, receiver_id)
    last_enqueued = Rails.cache.read(key)
    return if last_enqueued.nil?
    return if last_enqueued.to_f > enqueued_at.to_f

    giver = Participant.find_by(id: giver_id)
    receiver = Participant.find_by(id: receiver_id)
    event = Event.find_by(id: event_id)
    return unless giver && receiver && event&.drawn?

    Rails.cache.delete(key)
    ParticipantMailer.wishlist_updated(giver, receiver, event).deliver_now
  end
end
