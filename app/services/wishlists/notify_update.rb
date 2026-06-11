# frozen_string_literal: true

module Wishlists
  class NotifyUpdate
    DEBOUNCE = 15.minutes

    def self.schedule(giver:, receiver:, event:)
      return if giver.id == receiver.id

      key = cache_key(giver.id, receiver.id)
      enqueued_at = Time.current.to_f
      Rails.cache.write(key, enqueued_at, expires_in: DEBOUNCE + 5.minutes)
      NotifyWishlistUpdateJob.set(wait: DEBOUNCE).perform_later(giver.id, receiver.id, event.id, enqueued_at)
    end

    def self.cache_key(giver_id, receiver_id)
      "wishlist_update_notify:#{giver_id}:#{receiver_id}"
    end
  end
end
