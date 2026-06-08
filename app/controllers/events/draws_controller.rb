class Events::DrawsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event

  def create
    if @event.drawn?
      redirect_to event_path(@event), alert: t(".already_drawn")
      return
    end

    run_draw!
    redirect_to event_path(@event), notice: t(".created")
  rescue DrawServices::AssignmentGenerator::Error => e
    redirect_to event_path(@event), alert: t(".errors.#{e.code}")
  end

  private

  def run_draw!
    ActiveRecord::Base.transaction do
      draw = @event.create_draw!
      pairs = DrawServices::AssignmentGenerator.new(@event).call

      pairs.each do |pair|
        draw.assignments.create!(giver: pair[:giver], receiver: pair[:receiver])
      end

      draw.complete!

      @event.participants.where.not(rsvp_status: :declined).find_each do |participant|
        NotifyDrawJob.perform_later(participant.id)
      end
    end
  end

  def set_event
    @event = current_user.events.find_by(id: params[:event_id])
    return if @event.present?

    redirect_to events_path, alert: t("events.not_found")
  end
end
