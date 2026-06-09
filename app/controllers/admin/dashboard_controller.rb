module Admin
  class DashboardController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      @metrics = Admin::OverviewMetrics.call
      @trends = Admin::OverviewMetrics.trends
      @funnel = Admin::OverviewMetrics.funnel
    end
  end
end
