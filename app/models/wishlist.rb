class Wishlist < ApplicationRecord
  MAX_ITEMS = 20

  belongs_to :participant

  has_many :items, class_name: "WishlistItem", dependent: :destroy

  delegate :event, to: :participant

  def item_limit_reached?
    items.count >= MAX_ITEMS
  end

  def can_add_item?
    !item_limit_reached?
  end
end
