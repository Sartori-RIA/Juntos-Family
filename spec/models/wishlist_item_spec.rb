require "rails_helper"

RSpec.describe WishlistItem, type: :model do
  subject(:item) { build(:wishlist_item, wishlist: wishlists(:guest_wishlist)) }

  it { is_expected.to belong_to(:wishlist) }
  it { is_expected.to validate_presence_of(:url) }

  it "accepts safe HTTPS URLs" do
    item.url = "https://www.magazineluiza.com.br/produto/123"
    expect(item).to be_valid
  end

  it "rejects unsafe URLs" do
    item.url = "javascript:alert(1)"
    expect(item).not_to be_valid
    expect(item.errors[:url]).to be_present
  end
end
