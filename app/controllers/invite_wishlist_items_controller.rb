class InviteWishlistItemsController < ApplicationController
  include InviteTokenScoped

  before_action :set_participant_from_token
  before_action :set_wishlist
  before_action :authorize_wishlist!

  def create
    @item = WishlistItem.new(item_params.merge(wishlist: @wishlist))

    if @item.save
      PlatformAnalytics.track("wishlist.item_added", user: current_user, request: request,
                              participant_id: @participant.id, event_id: @participant.event_id)
      redirect_to invite_path(@participant.invite_token), notice: t("invites.wishlist.created")
    else
      @event = @participant.event
      @wishlist = @participant.wishlist
      load_assignment_context if @event.drawn?
      render template: "invites/show", status: :unprocessable_content
    end
  end

  def destroy
    @item = @wishlist.items.find(params[:id])
    authorize! :manage, @item
    @item.destroy!
    redirect_to invite_path(@participant.invite_token), notice: t("invites.wishlist.destroyed")
  end

  private

  def authorize_wishlist!
    authorize! :manage, @wishlist
  end

  def set_wishlist
    @wishlist = @participant.wishlist || @participant.create_wishlist!
  end

  def load_assignment_context
    @assignment = @participant.assignment_as_giver
    @receiver = @assignment&.receiver
    @receiver_wishlist = @receiver&.wishlist
  end

  def item_params
    params.require(:wishlist_item).permit(:url, :description, :price_min, :price_max, :notes)
  end
end
