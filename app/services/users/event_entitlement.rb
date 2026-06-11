# frozen_string_literal: true

module Users
  class EventEntitlement
    FREE_EVENT_LIMIT = 3

    def initialize(user)
      @user = user
    end

    def can_create_event?
      return false unless @user
      return true if @user.admin?
      return true if limit_disabled?

      active_event_count < FREE_EVENT_LIMIT
    end

    def at_limit?
      return false unless @user
      return false if @user.admin?
      return false if limit_disabled?

      active_event_count >= FREE_EVENT_LIMIT
    end

    def active_event_count
      @user.events.count
    end

    def remaining_slots
      [ FREE_EVENT_LIMIT - active_event_count, 0 ].max
    end

    private

    def limit_disabled?
      ENV["EVENT_LIMIT_DISABLED"] == "1"
    end
  end
end
