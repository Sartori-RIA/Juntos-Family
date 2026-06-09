# frozen_string_literal: true

module WishlistsHelper
  def gift_budget_label(event)
    return if event.gift_budget_max.blank?

    number_to_currency(event.gift_budget_max, unit: currency_unit)
  end

  def wishlist_item_over_budget?(item, event)
    Wishlists::BudgetHint.new(item, event).over_budget?
  end

  private

  def currency_unit
    case I18n.locale.to_s
    when "en" then "$"
    else "R$"
    end
  end
end
