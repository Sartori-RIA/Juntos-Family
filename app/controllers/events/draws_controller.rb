class Events::DrawsController < ApplicationController
  before_action :authenticate_user!
  load_and_authorize_resource :event

  def create
    authorize! :update, @event

    if @event.drawn?
      redirect_to event_path(@event), alert: t(".already_drawn")
      return
    end

    participant_ids = run_draw!
    PlatformAnalytics.track("draw.completed", user: current_user, request: request, event_id: @event.id)
    notify_draw_participants!(participant_ids)
    redirect_to event_path(@event), notice: t(".created")
  rescue DrawServices::AssignmentGenerator::Error => e
    redirect_to event_path(@event), alert: t(".errors.#{e.code}")
  rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, Net::OpenTimeout, Net::ReadTimeout, SocketError => e
    Rails.logger.error("[mail] draw notify failed (#{ENV.fetch('MAILCATCHER_HOST', 'localhost')}:#{ENV.fetch('MAILCATCHER_PORT', 1025)}): #{e.class}: #{e.message}")
    redirect_to event_path(@event), alert: t(".notify_failed")
  end

  private

  def run_draw!
    participant_ids = nil

    ActiveRecord::Base.transaction do
      draw = @event.create_draw!
      pairs = DrawServices::AssignmentGenerator.new(@event).call

      pairs.each do |pair|
        draw.assignments.create!(giver: pair[:giver], receiver: pair[:receiver])
      end

      draw.complete!

      participant_ids = @event.participants.where.not(rsvp_status: :declined).pluck(:id)
    end

    participant_ids
  end

  def notify_draw_participants!(participant_ids)
    participant_ids.each do |participant_id|
      NotifyDrawJob.perform_later(participant_id)
    end
  end
end
