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
    return if event_creation_blocked?
  end

  def create
    return if event_creation_blocked?
    @event.user = current_user

    if @event.save
      PlatformAnalytics.track("event.created", user: current_user, request: request, event_id: @event.id)
      redirect_after_save(@event, notice: t(".created"))
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_after_save(@event, notice: t(".updated"))
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    GoogleCalendar::Sync.before_destroy!(@event)
    @event.destroy!
    redirect_to events_path, notice: t(".destroyed")
  end

  private

  def event_params
    params.require(:event).permit(
      :title, :description, :event_on, :cover, :remote, :meeting_url,
      :create_google_meet, :gift_budget_max
    )
  end

  def event_creation_blocked?
    return false if Users::EventEntitlement.new(current_user).can_create_event?

    redirect_to events_path, alert: t("events.create.event_limit_reached",
                                      limit: Users::EventEntitlement::FREE_EVENT_LIMIT)
    true
  end

  def redirect_after_save(event, notice:)
    sync_result = GoogleCalendar::Sync.after_save!(event)

    if sync_result.failure?
      redirect_to event, alert: t(".meet_sync_failed")
    else
      redirect_to event, notice: notice
    end
  end
end
