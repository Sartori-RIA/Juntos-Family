module Admin
  class ExportsController < BaseController
    def show
      authorize! :manage, :admin_dashboard

      respond_to do |format|
        format.html
        format.csv do
          send_data Admin::MetricsCsvExporter.call,
                    filename: "juntos-metrics-#{Date.current}.csv",
                    type: "text/csv"
        end
      end
    end
  end
end
