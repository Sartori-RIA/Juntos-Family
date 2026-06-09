module Admin
  class DauDropAlertJob < ApplicationJob
    queue_as :default

    def perform
      return if alert_email.blank?

      yesterday = Date.yesterday
      current = daily_dau(yesterday)
      baseline = baseline_dau(yesterday)
      return if baseline.zero?
      return unless current < (baseline * drop_threshold)

      AdminMailer.dau_drop_alert(
        to: alert_email,
        current: current,
        baseline: baseline,
        day: yesterday
      ).deliver_now
    end

    private

    def daily_dau(day)
      DailyMetric.find_by(metric_on: day, metric_key: "dau_users")&.value.to_i
    end

    def baseline_dau(day)
      from = day - 7.days
      values = DailyMetric.for_key("dau_users").between_days(from, day - 1.day).pluck(:value)
      return 0 if values.empty?

      (values.sum / values.size.to_f).ceil
    end

    def drop_threshold
      ENV.fetch("ADMIN_DAU_DROP_THRESHOLD", "0.5").to_f
    end

    def alert_email
      ENV["ADMIN_ALERT_EMAIL"].presence
    end
  end
end
