# frozen_string_literal: true

class AccountDeletionsController < ApplicationController
  before_action :authenticate_user!
  before_action :load_deletion_summary, only: %i[show destroy]

  def show
    if current_user.admin?
      authorize! :update, current_user
      redirect_to edit_user_registration_path, alert: t(".admin_cannot_delete")
      return
    end

    authorize! :destroy, current_user
  end

  def destroy
    if current_user.admin?
      authorize! :update, current_user
      redirect_to edit_user_registration_path, alert: t(".admin_cannot_delete")
      return
    end

    authorize! :destroy, current_user

    unless valid_confirmation?
      @error_key = current_user.oauth_only? ? :invalid_confirmation : :invalid_password
      flash.now[:alert] = t(".#{@error_key}")
      return render :show, status: :unprocessable_content
    end

    result = Users::DeleteAccount.call(user: current_user)

    if result.success?
      sign_out(:user)
      redirect_to root_path, notice: t(".destroyed")
    else
      redirect_to edit_user_registration_path, alert: t(".#{result.error_key}")
    end
  end

  private

  def load_deletion_summary
    @organized_events_count = current_user.events.count
    @guest_invites_count = Participant.for_user(current_user)
      .joins(:event)
      .where.not(events: { user_id: current_user.id })
      .count
  end

  def valid_confirmation?
    if current_user.oauth_only?
      params.dig(:account_deletion, :confirmation).to_s.strip.upcase == confirmation_phrase
    else
      current_user.valid_password?(params.dig(:account_deletion, :current_password).to_s)
    end
  end

  def confirmation_phrase
    I18n.t("account.deletions.confirmation_phrase").upcase
  end
end
