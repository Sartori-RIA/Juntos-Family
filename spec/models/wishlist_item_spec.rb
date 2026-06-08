require "rails_helper"

RSpec.describe WishlistItem, type: :model do
  it "rejects unsafe URLs" do
    item = WishlistItem.new(
      wishlist: wishlists(:guest_wishlist),
      url: "javascript:alert(1)"
    )

    expect(item).not_to be_valid
    expect(item.errors[:url]).to be_present
  end
end
