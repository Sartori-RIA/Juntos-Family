class WishlistItem < ApplicationRecord
  belongs_to :wishlist

  validates :description, presence: true, if: -> { url.blank? }
  validate :url_must_be_safe, if: -> { url.present? }

  def linked?
    url.present?
  end

  private

  def url_must_be_safe
    validator = Wishlists::UrlSafetyValidator.new(url)
    return if validator.valid?

    errors.add(:url, validator.error_key)
  end
end
