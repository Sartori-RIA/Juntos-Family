require "rails_helper"

RSpec.describe "InviteWishlistItems", type: :request do
  let(:participant) { participants(:guest) }

  describe "POST /invites/:token/wishlist_items" do
    it "adds a safe wishlist item" do
      expect {
        post invite_wishlist_items_path(participant.invite_token), params: {
          wishlist_item: {
            url: "https://www.magazineluiza.com.br/produto/123",
            notes: "Tamanho M"
          }
        }
      }.to change(WishlistItem, :count).by(1)

      expect(response).to redirect_to(invite_path(participant.invite_token))
    end

    it "rejects unsafe URLs" do
      post invite_wishlist_items_path(participant.invite_token), params: {
        wishlist_item: { url: "javascript:alert(1)" }
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(WishlistItem.count).to eq(0)
    end
  end

  describe "DELETE /invites/:token/wishlist_items/:id" do
    it "removes a wishlist item" do
      item = wishlists(:guest_wishlist).items.create!(url: "https://example.com/gift")

      expect {
        delete invite_wishlist_item_path(participant.invite_token, item)
      }.to change(WishlistItem, :count).by(-1)

      expect(response).to redirect_to(invite_path(participant.invite_token))
    end
  end
end
