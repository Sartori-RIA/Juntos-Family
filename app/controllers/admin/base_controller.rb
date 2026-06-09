module Admin
  class BaseController < ApplicationController
    before_action :authenticate_user!

    layout "admin"

    def current_ability
      @current_ability ||= Ability.new(current_user)
    end
  end
end
