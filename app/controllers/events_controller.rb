class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event, only: %i[ show edit update destroy ]
  before_action :ensure_event_present!, only: %i[ show edit update destroy ]

  def index
    @events = current_user.events.order(event_on: :asc)
  end

  def show
  end

  def new
    @event = current_user.events.build
  end

  def create
    @event = current_user.events.build(event_params)

    if @event.save
      redirect_to @event, notice: t(".created")
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: t(".updated")
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @event.destroy!
    redirect_to events_path, notice: t(".destroyed")
  end

  private

  def set_event
    @event = current_user.events.find_by(id: params[:id])
  end

  def ensure_event_present!
    return if @event.present?

    redirect_to events_path, alert: t("events.not_found")
  end

  def event_params
    params.require(:event).permit(:title, :description, :event_on, :cover)
  end
end
