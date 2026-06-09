module Admin
  class AggregateDailyMetricsJob < ApplicationJob
    queue_as :default

    def perform(day = Date.yesterday)
      Admin::DailyMetricsAggregator.call(day)
    end
  end
end
