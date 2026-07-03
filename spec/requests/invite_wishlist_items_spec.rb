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

    it "adds an item with description only" do
      expect {
        post invite_wishlist_items_path(participant.invite_token), params: {
          wishlist_item: {
            description: "Camiseta regata — loja Descontão, tamanho M"
          }
        }
      }.to change(WishlistItem, :count).by(1)

      item = WishlistItem.last
      expect(item.url).to be_blank
      expect(item.description).to include("Descontão")
      expect(response).to redirect_to(invite_path(participant.invite_token))
    end

    it "rejects items without URL and description" do
      post invite_wishlist_items_path(participant.invite_token), params: {
        wishlist_item: { notes: "Só observação" }
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(WishlistItem.count).to eq(0)
    end

    it "rejects unsafe URLs" do
      post invite_wishlist_items_path(participant.invite_token), params: {
        wishlist_item: { url: "javascript:alert(1)" }
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(WishlistItem.count).to eq(0)
    end

    it "rejects items when the wishlist is at capacity" do
      wishlist = participant.wishlist
      (Wishlist::MAX_ITEMS - wishlist.items.count).times do |index|
        wishlist.items.create!(description: "Item #{index}")
      end

      expect {
        post invite_wishlist_items_path(participant.invite_token), params: {
          wishlist_item: { description: "Item extra" }
        }
      }.not_to change(WishlistItem, :count)

      expect(response).to have_http_status(:unprocessable_content)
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

  describe "GET /invites/:token with gift budget" do
    it "shows the budget banner when the event has a cap" do
      participant.event.update!(gift_budget_max: 50)

      get invite_path(participant.invite_token), headers: { "Accept-Language" => "pt-BR" }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include(I18n.t("invites.wishlist.budget_banner", locale: :"pt-BR", amount: "R$ 50,00"))
    end
  end
end
