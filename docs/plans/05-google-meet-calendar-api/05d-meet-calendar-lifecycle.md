# Sub-plan 05d — Meet lifecycle on Calendar

**#:** 05d  
**Epic:** [05 — Meet Calendar API](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [05c — Create Meet](./05c-meet-create-on-event.md)  
**Branch:** `feature/google-meet-calendar`

Calendar update/delete + mailer polish.

---

## Tasks

- [x] `GoogleCalendar::UpdateEvent` — `event_on` change
- [x] `GoogleCalendar::DeleteEvent` — destroy / unmark remote
- [x] UI: “Link created by Google” vs manual badge
- [x] Mailers / invites: “room created automatically” copy (i18n)
- [x] Specs: date update, destroy, mailer with generated URL

**Acceptance:** no orphan events on Google; manual fallback intact.
