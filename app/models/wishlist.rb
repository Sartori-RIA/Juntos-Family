class Wishlist < ApplicationRecord
  belongs_to :participant

  has_many :items, class_name: "WishlistItem", dependent: :destroy

  delegate :event, to: :participant
end
