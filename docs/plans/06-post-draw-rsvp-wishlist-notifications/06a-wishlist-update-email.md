# Sub-plan 06a — Post-draw wishlist-updated email

**#:** 06a  
**Epic:** [06 — Post-draw notifications](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [01 — Product MVP](../01-mvp-product.md)  
**Branch:** `feature/post-draw-wishlist-email`

Notify the **giver** when the drawn person adds items after the draw.

---

## Tasks

- [x] `NotifyWishlistUpdateJob` — fires on create/destroy of `WishlistItem` if `event.drawn?`
- [x] `ParticipantMailer#wishlist_updated(giver, receiver, event)`
- [x] 15 min debounce (multiple items → one email) via `Wishlists::NotifyUpdate` + cache
- [x] Mailer i18n pt-BR, en, es
- [x] Specs: job for the correct giver; no leak between tokens

**Acceptance:** giver receives email with the invite link (live wishlist).
