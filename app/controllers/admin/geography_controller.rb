module Admin
  class GeographyController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      @metrics = Admin::GeographyMetrics.call
    end
  end
end
