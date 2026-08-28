# Sub-plan 09b — Event gift cap

**#:** 09b  
**Epic:** [09 — Flexible wishlist](./README.md)  
**Status:** done  
**Priority:** P1  
**Depends on:** — (parallel to [09a](./09a-optional-url-store-items.md))  
**Branch:** `feature/wishlist-flexibility`

The organizer sets a suggested maximum value per gift when creating the event.

---

## Tasks

### Schema & model

- [x] Migration: `events.gift_budget_max` decimal(10,2), null: true
- [x] `Event` validation: numericality, allow_nil, greater_than_or_equal_to: 0

### Organizer UI

- [x] Event form: optional “Per-gift cap (R$)” field + hint
- [x] Event show: display cap if set

### Invite / wishlist UI

- [x] Banner at the top of the wishlist section: “Gifts up to R$ X”
- [x] Per item: indicator if `price_min`/`price_max` exceed the cap (`Wishlists::BudgetHint`)

### i18n & specs

- [x] Locales `events.gift_budget_*`, `invites.wishlist.budget_*`
- [x] Model + request specs; invite request with visible cap

**Acceptance:** organizer saves an event with a cap; participants see guidance on the wishlist; items above the cap remain allowed with a visual warning.
