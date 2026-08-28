# Sub-plan 06c — Redraw and pair-transfer UI

**#:** 06c  
**Epic:** [06 — Post-draw notifications](./README.md)  
**Status:** done  
**Priority:** P3  
**Depends on:** [06b — RSVP alerts](./06b-rsvp-decline-alerts.md)  
**Branch:** `feature/draw-reassignment-ui`

Organizer actions after a decline — **not** automatic in the first release.

---

## Product options

| Action | Description |
|--------|-------------|
| Full redraw | Invalidates the draw; new draw |
| Chain repair | Whoever drew the person who declined now draws who they drew (automatic) |
| Keep | Organizer resolves outside the app |

---

## Tasks

- [x] “Action needed” banner on the drawn event (`_organizer_action_banner`)
- [x] Service `Events::ChainRepair` (automatic chain repair + exclusions)
- [x] Service `Events::Redraw` (reuse existing draw)
- [x] Emails to affected pairs after the action (`NotifyPairReassignmentJob`)
- [x] Specs: exclusions respected; redraw and dismiss

**Acceptance:** organizer chooses the action explicitly; the draw stays valid or is redone with consent.
