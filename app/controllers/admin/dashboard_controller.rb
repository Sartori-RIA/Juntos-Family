module Admin
  class DashboardController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      @metrics = Admin::OverviewMetrics.call
    end
  end
end
