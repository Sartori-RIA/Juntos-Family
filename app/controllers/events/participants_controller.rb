class Events::ParticipantsController < ApplicationController
  before_action :authenticate_user!
  load_and_authorize_resource :event
  load_and_authorize_resource :participant, through: :event

  def new
  end

  def create
    if @participant.save
      redirect_to event_path(@event), notice: t(".created")
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @participant.update(participant_params)
      redirect_to event_path(@event), notice: t(".updated")
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @participant.destroy!
    redirect_to event_path(@event), notice: t(".destroyed")
  end

  def send_invite
    authorize! :update, @participant
    SendInvitationJob.perform_later(@participant.id)
    redirect_to event_path(@event), notice: t(".invite_queued")
  end

  private

  def participant_params
    params.require(:participant).permit(:name, :email)
  end
end
