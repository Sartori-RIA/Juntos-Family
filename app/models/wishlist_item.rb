class WishlistItem < ApplicationRecord
  belongs_to :wishlist

  MAX_STRING_LENGTH = 255
  MAX_DECIMAL = 99_999_999.99

  validates :description, presence: true, if: -> { url.blank? }
  validates :description, length: { maximum: MAX_STRING_LENGTH }, allow_nil: true
  validates :url, length: { maximum: MAX_STRING_LENGTH }, allow_nil: true
  validates :price_min, :price_max,
            numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: MAX_DECIMAL, allow_nil: true }
  validate :url_must_be_safe, if: -> { url.present? }
  validate :price_range_valid
  validate :wishlist_item_limit_not_exceeded, on: :create

  after_commit :schedule_wishlist_update_notification, on: %i[create destroy]

  def linked?
    url.present?
  end

  private

  def schedule_wishlist_update_notification
    participant = wishlist.participant
    event = participant.event
    return unless event.drawn?

    giver = participant.assignment_as_receiver&.giver
    return if giver.blank?

    Wishlists::NotifyUpdate.schedule(giver: giver, receiver: participant, event: event)
  end

  def wishlist_item_limit_not_exceeded
    return unless wishlist
    return unless wishlist.item_limit_reached?

    errors.add(:base, :item_limit_reached, count: Wishlist::MAX_ITEMS)
  end

  def price_range_valid
    return if price_min.blank? || price_max.blank?
    return if price_min <= price_max

    errors.add(:price_max, :less_than_min)
  end

  def url_must_be_safe
    validator = Wishlists::UrlSafetyValidator.new(url)
    return if validator.valid?

    errors.add(:url, validator.error_key)
  end
end
