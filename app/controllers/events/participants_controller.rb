class Events::ParticipantsController < ApplicationController
  before_action :authenticate_user!
  load_and_authorize_resource :event
  load_and_authorize_resource :participant, through: :event

  def new
    return if participant_creation_blocked?
  end

  def create
    return if participant_creation_blocked?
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
    PlatformAnalytics.track("invite.sent", user: current_user, request: request,
                            participant_id: @participant.id, event_id: @event.id)
    redirect_to event_path(@event), notice: t(".invite_queued")
  rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, Net::OpenTimeout, Net::ReadTimeout, SocketError => e
    Rails.logger.error("[mail] send_invite failed (#{ENV.fetch('MAILCATCHER_HOST', 'localhost')}:#{ENV.fetch('MAILCATCHER_PORT', 1025)}): #{e.class}: #{e.message}")
    redirect_to event_path(@event), alert: t(".invite_failed")
  end

  private

  def participant_params
    params.require(:participant).permit(:name, :email)
  end

  def participant_creation_blocked?
    return false if @event.can_add_participant?

    redirect_to event_path(@event),
                alert: t("events.participants.create.participant_limit_reached",
                         limit: Event::MAX_PARTICIPANTS)
    true
  end
end
