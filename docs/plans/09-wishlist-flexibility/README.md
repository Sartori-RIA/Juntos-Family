# Plan 09 — Flexible wishlist and gift cap _(epic)_

**#:** 09  
**File:** `09-wishlist-flexibility/README.md`  
**Status:** done  
**Priority:** P1  
**Depends on:** [01 — Product MVP](../01-mvp-product.md) (Phase 5 delivered)  
**Branch:** `feature/wishlist-flexibility`  
**Backlog:** [BL-052](../99-backlog.md)–[BL-053](../99-backlog.md)

Post-MVP product adjustments: items without a link (physical store) and a value cap set by the organizer.

> **ADR:** [0008](../../adr/0008-wishlist-open-url-policy.md) — optional URL amendment  
> **Security:** URL validation only when provided — [wishlist-url-security.md](../../guidelines/wishlist-url-security.md)

---

## Goal

1. A participant can register a wish **without a URL** (e.g. “tank top from Descontão”).
2. The organizer can set a **per-gift cap** when creating/editing an event (e.g. maximum R$ 50).

---

## Product decisions

| Decision | Choice |
|----------|--------|
| Item URL | **Optional** — must have a URL **or** a textual description |
| Item description | `description` field (string) — e.g. product + physical store |
| URL validation | `UrlSafetyValidator` runs only if `url` is present |
| Event cap | `events.gift_budget_max` (decimal, optional) — guidance for the buyer |
| Enforcement | **Informative** in this epic's MVP — show a warning if an item exceeds the cap; do not block save |
| Affiliates ([08](../08-wishlist-affiliate-mvp.md)) | Items without a URL skip affiliate transformation |

---

## Sub-plans

| # | Delivery | Status |
|---|----------|--------|
| [09a](./09a-optional-url-store-items.md) | Optional URL + `description` + UI | done |
| [09b](./09b-event-gift-budget-cap.md) | Event cap + invite/wishlist display | done |

**Order:** 09a → 09b (09b can show the cap on the wishlist independently)

---

## Definition of done (epic)

- [x] ADR 0008 amended (optional URL)
- [x] Sub-plans 09a–09b done
- [x] Model + request specs green
- [x] i18n pt-BR, en, es

---

## References

- [01 — Phase 5 Wishlists](../01-mvp-product.md#phase-5--wishlists)
- [ADR 0008](../../adr/0008-wishlist-open-url-policy.md)
