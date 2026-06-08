module InviteTokenScoped
  extend ActiveSupport::Concern

  private

  def set_participant_from_token
    @participant = Participant.find_by!(invite_token: params[:token])
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: t("invites.not_found")
  end
end
