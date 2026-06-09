module Admin
  class TrafficController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      @metrics = Admin::TrafficMetrics.call
    end
  end
end
