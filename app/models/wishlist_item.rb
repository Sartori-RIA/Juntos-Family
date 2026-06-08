class WishlistItem < ApplicationRecord
  belongs_to :wishlist

  validates :url, presence: true
  validate :url_must_be_safe

  private

  def url_must_be_safe
    validator = Wishlists::UrlSafetyValidator.new(url)
    return if validator.valid?

    errors.add(:url, validator.error_key)
  end
end
