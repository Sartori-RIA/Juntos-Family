module Admin
  class DailyMetricsAggregator
    EVENT_COUNT_KEYS = PlatformEvent.distinct.pluck(:name).freeze

    def self.call(day = Date.yesterday)
      new(day).call
    end

    def initialize(day)
      @day = day.to_date
    end

    def call
      ActiveRecord::Base.transaction do
        upsert_metric("dau_users", active_users_count)
        upsert_event_counts
        upsert_country_counts
        upsert_locale_counts
      end
    end

    private

    attr_reader :day

    def scope
      PlatformEvent.on_day(day)
    end

    def upsert_metric(key, value)
      record = DailyMetric.find_or_initialize_by(metric_on: day, metric_key: key)
      record.value = value
      record.save!
    end

    def upsert_event_counts
      scope.group(:name).count.each do |name, count|
        upsert_metric("event:#{name}", count)
      end
    end

    def upsert_country_counts
      scope.where.not(country_code: nil).group(:country_code).count.each do |code, count|
        upsert_metric("country:#{code}", count)
      end
    end

    def upsert_locale_counts
      scope.where.not(locale: nil).group(:locale).count.each do |locale, count|
        upsert_metric("locale:#{locale}", count)
      end
    end

    def active_users_count
      scope.where.not(user_id: nil).distinct.count(:user_id)
    end
  end
end
