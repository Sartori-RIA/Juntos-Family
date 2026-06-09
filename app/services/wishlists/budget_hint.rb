# frozen_string_literal: true

module Wishlists
  class BudgetHint
    def initialize(item, event)
      @item = item
      @event = event
    end

    def over_budget?
      return false unless budget_defined?

      reference_price = @item.price_max || @item.price_min
      return false if reference_price.blank?

      reference_price > @event.gift_budget_max
    end

    def budget_defined?
      @event.gift_budget_max.present?
    end
  end
end
