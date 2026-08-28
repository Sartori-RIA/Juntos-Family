# Plan 05 — Automatic Google Meet (Calendar API) _(epic)_

**#:** 05  
**File:** `05-google-meet-calendar-api/README.md`  
**Status:** done  
**Priority:** P2  
**Depends on:** [03 — Manual Meet](../03-landing-google-meet.md), [04 — Google linking](../04-google-account-linking/README.md)  
**Branch:** `feature/google-meet-calendar`  
**Backlog:** [BL-004](../99-backlog.md)–[BL-005](../99-backlog.md)

Automatic Meet for remote events; manual fallback (3a) remains.

> **Google Console:** Meet and Calendar APIs enabled  
> **ADR:** [0012](../../adr/0012-google-calendar-oauth-tokens.md)

---

## Goal

Organizer with Google + authorized Calendar marks a remote event → the app generates a Meet link.

**Privacy:** do not invite Juntos participants to Calendar — only the link on the invite.

---

## Product decisions

| Decision | Choice |
|----------|--------|
| Meet opt-in | **Toggle** on the event form — organizer chooses whether they want Meet; **default off** |
| Remote ≠ Meet required | `remote: true` without Meet is valid (online gathering with Zoom pasted later, or no link yet) |
| Who uses automatic Meet | Organizer with Google identity + Calendar token **and** toggle on |
| API failure | Warning + paste manual link (3a) |
| Participants on Calendar | No |
| Automatic Zoom/Teams | Out of scope |

---

## Sub-plans

| # | Delivery | Status |
|---|----------|--------|
| [05a](./05a-calendar-tokens-adr.md) | ADR 0012 + token migrations | done |
| [05b](./05b-calendar-oauth.md) | Incremental Calendar OAuth | done |
| [05c](./05c-meet-create-on-event.md) | Create Meet on save | done |
| [05d](./05d-meet-calendar-lifecycle.md) | Update/delete + mailers | done |

**Order:** 05a → 05b → 05c → 05d

---

## Current state (3a — done)

- `events.remote` + manual `events.meeting_url`
- `Events::MeetingUrlValidator`, UI, mailers, invites

---

## Definition of done (epic)

- [x] ADR 0012 accepted
- [x] Sub-plans 05a–05d done
- [x] Manual fallback intact
- [x] Service + request + job specs green

---

## References

- [03 — Following plans](../03-landing-google-meet.md#following-plans-out-of-this-scope)
- [Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
