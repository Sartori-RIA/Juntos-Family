# Sub-plan 06b — Post-draw decline alerts

**#:** 06b  
**Epic:** [06 — Post-draw notifications](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [01 — Product MVP](../01-mvp-product.md)  
**Branch:** `feature/post-draw-rsvp-alerts`

Notify the organizer and the affected pair when RSVP → `declined` after the draw.

---

## Rules

- Window ≥ 7 days for automatic redraw suggestions (configurable via `POST_DRAW_REDRAW_SUGGESTION_DAYS`)
- Notify: organizer, giver, and receiver of the person who declined
- Badge `needs_organizer_action` on the event

---

## Tasks

- [x] `Participants::RsvpChangeHandler` on RSVP update
- [x] `NotifyOrganizerDeclineJob` + `NotifyAffectedPairsJob`
- [x] Badge on the events dashboard (`organizer_status` + `EventsHelper`)
- [x] Specs: post-draw decline; &lt; 7 days without automatic redraw

**Acceptance:** organizer knows in time; no automatic redraw.
