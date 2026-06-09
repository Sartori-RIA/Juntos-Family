# frozen_string_literal: true

module GoogleCalendar
  class Client
    CALENDAR_ID = "primary"

    def initialize(user)
      @user = user
    end

    def authorized?
      @user.google_calendar_authorized?
    end

    def calendar_service
      Google::Apis::CalendarV3::CalendarService.new.tap do |service|
        service.authorization = TokenRefresher.new(@user).signet_client
      end
    end
  end
end
