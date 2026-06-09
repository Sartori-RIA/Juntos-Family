# frozen_string_literal: true

class AddWishlistFlexibilityFields < ActiveRecord::Migration[8.1]
  def change
    change_table :wishlist_items, bulk: true do |t|
      t.string :description
      t.change_null :url, true
    end

    add_column :events, :gift_budget_max, :decimal, precision: 10, scale: 2
  end
end
