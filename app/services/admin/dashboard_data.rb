# frozen_string_literal: true

module Admin
  class DashboardData
    CACHE_KEY = "admin/dashboard/v1"
    CACHE_TTL = 10.minutes

    def self.call
      Rails.cache.fetch(CACHE_KEY, expires_in: CACHE_TTL) do
        {
          metrics: OverviewMetrics.call,
          trends: OverviewMetrics.trends,
          funnel: OverviewMetrics.funnel,
          recent_signups: RecentSignups.call
        }
      end
    end
  end
end
