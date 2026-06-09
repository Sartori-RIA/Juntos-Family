class LandingController < ApplicationController
  layout "landing"

  def show
    redirect_to events_path if user_signed_in?
  end
end
