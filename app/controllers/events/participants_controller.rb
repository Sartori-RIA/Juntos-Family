class Events::ParticipantsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :set_participant, only: %i[ edit update destroy send_invite ]

  def new
    @participant = @event.participants.build
  end

  def create
    @participant = @event.participants.build(participant_params)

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
    SendInvitationJob.perform_later(@participant.id)
    redirect_to event_path(@event), notice: t(".invite_queued")
  end

  private

  def set_event
    @event = current_user.events.find_by(id: params[:event_id])
    return if @event.present?

    redirect_to events_path, alert: t("events.not_found")
  end

  def set_participant
    @participant = @event.participants.find(params[:id])
  end

  def participant_params
    params.require(:participant).permit(:name, :email)
  end
end
