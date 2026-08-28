# Plan 06 — Post-draw notifications _(epic)_

**#:** 06  
**File:** `06-post-draw-rsvp-wishlist-notifications/README.md`  
**Status:** done  
**Priority:** P2  
**Depends on:** [01 — Product MVP](../01-mvp-product.md)  
**Backlog:** [BL-010](../99-backlog.md)–[BL-012](../99-backlog.md)

Behavior when guests change wishlist or RSVP **after** the draw.

---

## Delivered behavior

| Situation | Behavior |
|-----------|----------|
| Wishlist updated after the draw | Debounced email to the **giver** |
| RSVP → declined after the draw | Organizer + affected pairs notified; **Action needed** badge |
| Organizer responds | Local transfer, redraw (≥7 days), or keep |

---

## Sub-plans

| # | Delivery | Priority | Status |
|---|----------|----------|--------|
| [06a](./06a-wishlist-update-email.md) | Wishlist email to the giver | P2 | done |
| [06b](./06b-rsvp-decline-alerts.md) | Decline alerts | P2 | done |
| [06c](./06c-draw-reassignment-ui.md) | Redraw / transfer UI | P3 | done |

**Suggested order:** 06a (low risk, high value) → 06b → 06c

---

## Definition of done (minimum epic)

- [x] 06a + 06b done
- [x] 06c done

---

## References

- [01 — MVP](../01-mvp-product.md) phases 5–6
- [99 — Backlog](../99-backlog.md)
