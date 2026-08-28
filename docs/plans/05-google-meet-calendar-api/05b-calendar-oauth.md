# Sub-plan 05b — Calendar OAuth authorization

**#:** 05b  
**Epic:** [05 — Meet Calendar API](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [05a — Tokens + ADR](./05a-calendar-tokens-adr.md)  
**Branch:** `feature/google-meet-calendar`

Incremental OAuth with `access_type: offline` and Calendar scope.

---

## Tasks

- [x] OmniAuth provider `google_calendar` separate from login
- [x] `Users::GoogleCalendarAuthorizer` — persists tokens on callback
- [x] My account UI: authorize / revoke Calendar
- [x] Specs: callback mock with `credentials`

**Acceptance:** organizer authorizes Calendar once; automatic refresh.
