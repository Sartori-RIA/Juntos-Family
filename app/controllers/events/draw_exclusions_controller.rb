class Events::DrawExclusionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :ensure_not_drawn!

  def index
    @exclusions = @event.draw_exclusions.includes(:from_participant, :to_participant)
    @participants = @event.participants.order(:name)
  end

  def create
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
    exclusion = @event.draw_exclusions.find(params[:id])
    exclusion.destroy!
    redirect_to event_draw_exclusions_path(@event), notice: t(".destroyed")
  end

  private

  def set_event
    @event = current_user.events.find_by(id: params[:event_id])
    return if @event.present?

    redirect_to events_path, alert: t("events.not_found")
  end

  def ensure_not_drawn!
    return unless @event.drawn?

    redirect_to event_path(@event), alert: t(".already_drawn")
  end
end
