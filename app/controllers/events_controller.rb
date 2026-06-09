class EventsController < ApplicationController
  before_action :authenticate_user!
  load_and_authorize_resource except: :index

  def index
    authorize! :read, Event

    @events = current_user.events.includes(:draw, :participants).order(event_on: :asc)
  end

  def show
    ActiveRecord::Associations::Preloader.new(
      records: [ @event ],
      associations: [ :participants, :draw, { cover_attachment: :blob } ]
    ).call
  end

  def new
  end

  def create
    @event.user = current_user

    if @event.save
      PlatformAnalytics.track("event.created", user: current_user, request: request, event_id: @event.id)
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

  def event_params
    params.require(:event).permit(:title, :description, :event_on, :cover, :remote, :meeting_url)
  end
end
