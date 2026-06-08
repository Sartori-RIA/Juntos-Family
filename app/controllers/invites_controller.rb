class InvitesController < ApplicationController
  include InviteTokenScoped

  before_action :set_participant_from_token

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
