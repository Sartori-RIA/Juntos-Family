# frozen_string_literal: true

module Users
  class DeleteAccount
    Result = Data.define(:status, :error_key) do
      def success? = status == :success
      def failure? = status == :failure
    end

    def self.call(user:)
      new(user:).call
    end

    def initialize(user:)
      @user = user
    end

    def call
      return failure(:admin_cannot_delete) if @user.admin?

      ActiveRecord::Base.transaction do
        cleanup_google_calendar_events!
        anonymize_analytics!
        @user.destroy!
      end

      Result.new(status: :success, error_key: nil)
    rescue ActiveRecord::RecordNotDestroyed, ActiveRecord::InvalidForeignKey => e
      Rails.error.report(e, context: { user_id: @user.id })
      failure(:destroy_failed)
    end

    private

    def failure(error_key)
      Result.new(status: :failure, error_key: error_key)
    end

    def cleanup_google_calendar_events!
      @user.events.find_each do |event|
        GoogleCalendar::Sync.before_destroy!(event)
      rescue StandardError => e
        Rails.error.report(e, context: { event_id: event.id, user_id: @user.id })
      end
    end

    def anonymize_analytics!
      user_id = @user.id

      PlatformEvent.where(user_id: user_id).update_all(user_id: nil, updated_at: Time.current)
      Ahoy::Event.where(user_id: user_id).update_all(user_id: nil)
      Ahoy::Visit.where(user_id: user_id).update_all(user_id: nil)
    end
  end
end
