# Sub-plan 05c — Create Meet when saving the event

**#:** 05c  
**Epic:** [05 — Meet Calendar API](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [05b — Calendar OAuth](./05b-calendar-oauth.md)  
**Branch:** `feature/google-meet-calendar`

`GoogleCalendar::CreateEventWithMeet` **only** when the organizer opts in via toggle.

---

## Product decision (2026-06-08)

A remote event **does not** imply automatic Meet. The organizer decides explicitly:

| Field / UI | Behavior |
|------------|----------|
| `remote` | “Remote event / online gathering” — independent of Meet |
| `create_google_meet` (boolean, default `false`) | “Use Google Meet” toggle — visible if remote **and** Calendar authorized |
| `meeting_url` | Manual (3a) when toggle off, API failed, or no Google linked |

**Toggle default:** off — avoids creating Google rooms without intent.

---

## Tasks

- [x] Migration: `events.create_google_meet` boolean, default `false`, null: false
- [x] Gem `google-apis-calendar_v3`
- [x] `app/services/google_calendar/` — `client`, `token_refresher`, `create_event_with_meet`, `sync`
- [x] “Use Google Meet” toggle on the form (only if `remote` + Calendar OK)
- [x] API failure → flash warning; event save does not block; manual fallback
- [x] Specs: remote without toggle does not call Calendar; toggle on generates Meet

**Acceptance:** with toggle on, valid `meeting_url` `meet.google.com` without manual input; with toggle off, no Calendar API call.

**Privacy:** do not invite Juntos participants to the Calendar event.
