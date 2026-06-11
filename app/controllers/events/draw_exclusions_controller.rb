class Events::DrawExclusionsController < ApplicationController
  before_action :authenticate_user!
  load_and_authorize_resource :event
  load_and_authorize_resource :draw_exclusion, through: :event, only: :destroy
  before_action :ensure_not_drawn!
  before_action :ensure_ready_to_exclude!

  def index
    @exclusions = @event.draw_exclusions.includes(:from_participant, :to_participant)
    @participants = @event.participants.order(:name)
  end

  def create
    authorize! :update, @event

    from = @event.participants.find(params[:from_participant_id])
    to = @event.participants.find(params[:to_participant_id])

    if params[:couple] == "1"
      DrawServices::ExclusionRules.add_couple(@event, from, to)
    else
      @event.draw_exclusions.create!(from_participant: from, to_participant: to)
    end

    redirect_to event_draw_exclusions_path(@event), notice: t(".created")
  rescue ActiveRecord::RecordInvalid => e
    redirect_to event_draw_exclusions_path(@event), alert: e.record.errors.full_messages.to_sentence
  end

  def destroy
    @draw_exclusion.destroy!
    redirect_to event_draw_exclusions_path(@event), notice: t(".destroyed")
  end

  private

  def ensure_not_drawn!
    return unless @event.drawn?

    redirect_to event_path(@event), alert: t(".already_drawn")
  end

  def ensure_ready_to_exclude!
    return if @event.ready_to_exclude?

    redirect_to event_path(@event), alert: t(".insufficient_participants")
  end
end
