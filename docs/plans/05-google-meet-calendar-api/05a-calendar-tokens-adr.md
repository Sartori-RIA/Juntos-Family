# Sub-plan 05a — ADR 0012 and Calendar token model

**#:** 05a  
**Epic:** [05 — Meet Calendar API](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [04 — Google linking](../04-google-account-linking/README.md)  
**Branch:** `feature/google-meet-calendar`

Security decisions **before** persisting refresh tokens.

---

## Tasks

- [x] Write `docs/adr/0012-google-calendar-oauth-tokens.md`
- [x] Migration: encrypted tokens + `events.google_calendar_event_id`, `events.meet_auto_created`
- [x] Update `docs/adr/README.md` and `docs/README.md`

**Acceptance:** ADR accepted; schema defined; no tokens in clear text.

---

## Decisions (ADR draft)

- Storage: `google_calendar_credentials`
- Encryption: `ActiveRecord::Encryption`
- Scope: `calendar.events`
- Revocation when unlinking Google or revoking Calendar
