# frozen_string_literal: true

module Events
  class DrawReassignmentsController < ApplicationController
    before_action :authenticate_user!
    load_and_authorize_resource :event

    def redraw
      authorize! :update, @event
      Events::Redraw.new(@event).call
      redirect_to event_path(@event), notice: t("events.draw_reassignments.redrawn")
    rescue Events::Redraw::Error => e
      redirect_to event_path(@event), alert: draw_reassignment_error(e.code)
    rescue DrawServices::AssignmentGenerator::Error => e
      redirect_to event_path(@event), alert: t("events.draws.create.errors.#{e.code}")
    end

    def transfer
      authorize! :update, @event
      declined = @event.participants.find(params[:declined_participant_id])
      replacement = @event.participants.find(params[:replacement_participant_id])

      Events::LocalPairTransfer.new(@event, declined: declined, replacement: replacement).call
      redirect_to event_path(@event), notice: t("events.draw_reassignments.transferred")
    rescue Events::LocalPairTransfer::Error => e
      redirect_to event_path(@event), alert: draw_reassignment_error(e.code)
    rescue ActiveRecord::RecordNotFound
      redirect_to event_path(@event), alert: t("events.draw_reassignments.errors.generic")
    end

    def dismiss
      authorize! :update, @event
      @event.participants.where.not(post_draw_declined_at: nil).update_all(post_draw_declined_at: nil, updated_at: Time.current)
      redirect_to event_path(@event), notice: t("events.draw_reassignments.dismissed")
    end

    private

    def draw_reassignment_error(code)
      t("events.draw_reassignments.errors.#{code}", default: t("events.draw_reassignments.errors.generic"))
    end
  end
end
