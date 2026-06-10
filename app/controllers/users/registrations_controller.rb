module Users
  class RegistrationsController < Devise::RegistrationsController
    def destroy
      redirect_to delete_account_path
    end

    def create
      super do |resource|
        next unless resource.persisted?

        PlatformAnalytics.track("user.registered", user: resource, request: request)
        SendWelcomeEmailJob.perform_later(resource.id)
      end
    end

    protected

    def update_resource(resource, params)
      if resource.oauth_only?
        oauth_account_update(resource, params)
      else
        resource.update_with_password(params)
      end
    end

    private

    def oauth_account_update(resource, params)
      params = params.dup
      params.delete(:current_password)

      if params[:password].present?
        resource.update(params)
      else
        resource.update_without_password(params)
      end
    end
  end
end
