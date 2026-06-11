module EventsHelper
  STATUS_STYLES = {
    drawn: "border-green-200 bg-green-50 text-green-800",
    needs_organizer_action: "border-red-200 bg-red-50 text-red-800",
    ready_to_draw: "border-amber-200 bg-amber-50 text-amber-900",
    pending_rsvps: "border-sky-200 bg-sky-50 text-sky-900",
    needs_participants: "border-stone-200 bg-stone-50 text-stone-700"
  }.freeze

  def event_status_label(event)
    t("events.status.#{event.organizer_status}")
  end

  def event_status_badge(event, extra_classes: nil)
    status = event.organizer_status
    classes = event_status_classes(status)
    tag.span event_status_label(event),
             class: [ "inline-flex rounded-full px-2.5 py-0.5 text-xs font-medium", classes, extra_classes ].compact.join(" ")
  end

  def event_status_classes(status)
    STATUS_STYLES.fetch(status)
  end

  def event_creation_allowed?(user)
    Users::EventEntitlement.new(user).can_create_event?
  end

  def event_creation_at_limit?(user)
    Users::EventEntitlement.new(user).at_limit?
  end

  def rsvp_status_badge(participant)
    color = case participant.rsvp_status
    when "confirmed" then "bg-emerald-50 text-emerald-800"
    when "declined" then "bg-red-50 text-red-800"
    when "maybe" then "bg-amber-50 text-amber-900"
    else "bg-stone-100 text-stone-700"
    end

    tag.span t("models.participant.rsvp_status.#{participant.rsvp_status}"),
             class: "inline-flex rounded-full px-2.5 py-0.5 text-xs font-medium #{color}"
  end
end
