# frozen_string_literal: true

require "rails_helper"

RSpec.describe WishlistItem, type: :model do
  subject(:item) { build(:wishlist_item, wishlist: wishlists(:guest_wishlist)) }

  it { is_expected.to belong_to(:wishlist) }

  it "accepts safe HTTPS URLs without description" do
    item.url = "https://www.magazineluiza.com.br/produto/123"
    item.description = nil
    expect(item).to be_valid
  end

  it "accepts description without URL" do
    item.url = nil
    item.description = "Camiseta regata — loja Descontão, tamanho M"
    expect(item).to be_valid
  end

  it "is invalid without URL and description" do
    item.url = nil
    item.description = nil
    expect(item).not_to be_valid
    expect(item.errors[:description]).to be_present
  end

  it "rejects unsafe URLs" do
    item.url = "javascript:alert(1)"
    expect(item).not_to be_valid
    expect(item.errors[:url]).to be_present
  end

  it "skips URL validation when URL is blank" do
    item.url = nil
    item.description = "Livro na livraria do shopping"
    expect(item).to be_valid
  end
end
