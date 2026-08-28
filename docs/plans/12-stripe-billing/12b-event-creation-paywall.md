# Sub-plan 12b — Event-creation paywall

**#:** 12b  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** waiting  
**Priority:** P2  
**Depends on:** [12a](./12a-freemium-entitlements.md)  
**Branch:** `feature/stripe-billing`

UX and authorization when the organizer hits the free limit.

---

## Goal

Block creating the 4th+ event with a clear message and CTAs to **pay R$ 10** or **subscribe annually (R$ 100/year)** — without an aggressive tone ([monetization-ux.md](../../guidelines/monetization-ux.md)).

---

## Integration points

| Where | Behavior |
|-------|----------|
| `EventsController#new` / `#create` | [x] early return + entitlement _(Stripe paywall in 12b)_ |
| Dashboard / event list | [x] Banner when 3/3 active events _(2/3 counter in 12b)_ |
| "New event" button | [x] Disabled at the limit _(paywall link in 12b)_ |
| Landing / pricing | Section on the landing — see [12e](./12e-landing-pricing.md) |

---

## Paywall UI

- [ ] View `billing/upgrade` or Turbo modal — explains the limit, shows options:
  - **R$ 10** — this event
  - **R$ 100/year** — unlimited events in the period
- [ ] **Promo code** field (optional) — passed through to Checkout; see [12f](./12f-coupons-admin.md)
- [ ] Support for `?promo=CODE` in the URL (gift deep link)
- [ ] i18n copy `config/locales/views/billing/` (pt-BR, en, es)
- [ ] Visible counter in My account: "X of 3 free events used"
- [ ] Active subscriber: "Unlimited plan" badge + Stripe portal link (12d)

---

## CanCanCan

- [x] Ability `:create, Event` conditioned on `Users::EventEntitlement` (+ specs)

---

## Tests

- [ ] Request spec: 4th event without payment → redirect paywall
- [ ] Request spec: with `BILLING_ENABLED=0` → creates normally
- [ ] Request spec: subscriber creates N events

**Acceptance:** the user understands why they are blocked and has two explicit upgrade paths.
