require "csv"

module Admin
  class MetricsCsvExporter
    HEADERS = %w[metric_on metric_key value].freeze

    def self.call(from: 90.days.ago.to_date, to: Date.current)
      new(from:, to:).call
    end

    def initialize(from:, to:)
      @from = from
      @to = to
    end

    def call
      CSV.generate do |csv|
        csv << HEADERS
        daily_rows.each { |row| csv << row }
        csv << []
        csv << %w[summary_key value]
        summary_rows.each { |row| csv << row }
      end
    end

    private

    attr_reader :from, :to

    def daily_rows
      DailyMetric.between_days(from, to).order(:metric_on, :metric_key).pluck(:metric_on, :metric_key, :value)
    end

    def summary_rows
      [
        [ "users_total", User.count ],
        [ "events_total", Event.count ],
        [ "participants_total", Participant.count ],
        [ "draws_completed_total", Draw.where.not(completed_at: nil).count ]
      ]
    end
  end
end
