module Admin
  class DashboardController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      dashboard = Admin::DashboardData.call
      @metrics = dashboard[:metrics]
      @trends = dashboard[:trends]
      @funnel = dashboard[:funnel]
      @recent_signups = dashboard[:recent_signups]
    end
  end
end
