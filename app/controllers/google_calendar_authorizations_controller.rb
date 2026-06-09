# frozen_string_literal: true

class GoogleCalendarAuthorizationsController < ApplicationController
  before_action :authenticate_user!

  def destroy
    authorize! :update, current_user

    current_user.google_calendar_credential&.destroy!
    redirect_to edit_user_registration_path, notice: t(".revoked")
  end
end
