require "rails_helper"

RSpec.describe "Events", type: :request do
  let(:user) { users(:ana) }
  let(:other_user) { users(:bruno) }
  let(:event) { events(:natal) }

  describe "GET /events" do
    it "redirects guests to sign in" do
      get events_path
      expect(response).to redirect_to(new_user_session_path)
    end

    it "lists the current user's events" do
      sign_in_as user
      get events_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(event.title)
    end
  end

  describe "GET /events/:id" do
    it "shows the organizer's event" do
      sign_in_as user
      get event_path(event)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(event.title)
    end

    it "does not show another user's event" do
      sign_in_as other_user
      get event_path(event)
      expect(response).to redirect_to(events_path)
    end

    it "renders a friendly 404 for a missing event" do
      sign_in_as user
      get event_path(999_999)

      expect(response).to have_http_status(:not_found)
      expect(response.body).to include(I18n.t("errors.pages.not_found.title"))
      expect(response.body).to include(I18n.t("errors.pages.not_found.code"))
    end
  end

  describe "POST /events" do
    it "creates an event" do
      sign_in_as user

      expect {
        post events_path, params: {
          event: {
            title: "Aniversário",
            description: "Festa surpresa",
            event_on: Date.current + 30
          }
        }
      }.to change(Event, :count).by(1)

      expect(response).to redirect_to(event_path(Event.last))
    end

    it "redirects when the organizer already has three active events" do
      sign_in_as user
      2.times { create(:event, user: user) }

      expect {
        post events_path, params: {
          event: {
            title: "Quarto evento",
            event_on: Date.current + 30
          }
        }
      }.not_to change(Event, :count)

      expect(response).to redirect_to(events_path)
      expect(flash[:alert]).to eq(
        I18n.t("events.create.event_limit_reached", limit: Users::EventEntitlement::FREE_EVENT_LIMIT)
      )
    end
  end

  describe "GET /events/new" do
    it "redirects when the organizer is at the active event limit" do
      sign_in_as user
      2.times { create(:event, user: user) }

      get new_event_path

      expect(response).to redirect_to(events_path)
      expect(flash[:alert]).to be_present
    end
  end

  describe "GET /events" do
    it "shows the event limit banner when the organizer is at capacity" do
      sign_in_as user
      2.times { create(:event, user: user) }

      get events_path

      expect(response.body).to include(
        I18n.t("events.index.event_limit_reached", limit: Users::EventEntitlement::FREE_EVENT_LIMIT)
      )
    end
  end

  describe "PATCH /events/:id" do
    it "updates the organizer's event" do
      sign_in_as user

      patch event_path(event), params: { event: { title: "Natal em família" } }
      expect(response).to redirect_to(event_path(event))
      expect(event.reload.title).to eq("Natal em família")
    end

    it "does not update another user's event" do
      sign_in_as other_user

      patch event_path(event), params: { event: { title: "Hack" } }
      expect(response).to redirect_to(events_path)
      expect(event.reload.title).not_to eq("Hack")
    end
  end

  describe "DELETE /events/:id" do
    it "destroys the organizer's event" do
      sign_in_as user

      expect {
        delete event_path(event)
      }.to change(Event, :count).by(-1)

      expect(response).to redirect_to(events_path)
    end
  end
end
