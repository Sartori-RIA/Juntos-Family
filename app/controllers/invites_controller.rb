class InvitesController < ApplicationController
  include InviteTokenScoped

  before_action :set_participant_from_token
  before_action :authorize_guest_participant!, only: %i[ show update ]

  def show
    @item = WishlistItem.new
    load_invite_context
  end

  def update
    if @participant.update(rsvp_params)
      redirect_to invite_path(@participant.invite_token), notice: t(".updated")
    else
      load_invite_context
      render :show, status: :unprocessable_content
    end
  end

  private

  def authorize_guest_participant!
    if action_name == "update"
      authorize! :update, @participant
    else
      authorize! :read, @participant
    end
  end

  def load_invite_context
    @event = @participant.event
    @wishlist = @participant.wishlist || @participant.create_wishlist!
    load_assignment_context if @event.drawn?
  end

  def load_assignment_context
    @assignment = @participant.assignment_as_giver
    @receiver = @assignment&.receiver
    @receiver_wishlist = @receiver&.wishlist
  end

  def rsvp_params
    params.require(:participant).permit(:rsvp_status)
  end
end
