class MyInvitesController < ApplicationController
  before_action :authenticate_user!

  def index
    authorize! :read, :my_invites

    Participant.link_orphaned_to_user!(current_user)
    @participants = current_user.invite_participations.includes(:event).joins(:event).order("events.event_on ASC")
  end
end
