require "rails_helper"

RSpec.describe Wishlist, type: :model do
  it { is_expected.to belong_to(:participant) }
  it { is_expected.to have_many(:items).class_name("WishlistItem").dependent(:destroy) }

  it "delegates event to participant" do
    wishlist = wishlists(:guest_wishlist)
    expect(wishlist.event).to eq(wishlist.participant.event)
  end

  it "can be built with a factory" do
    participant = create(:participant)
    expect(participant.wishlist).to be_present
  end
end
