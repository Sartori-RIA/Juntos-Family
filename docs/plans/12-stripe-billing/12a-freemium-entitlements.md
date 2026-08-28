# Sub-plan 12a — Freemium entitlements + data model

**#:** 12a  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** in progress _(anti-abuse foundation on branch 06; Stripe pending)_  
**Priority:** P2  
**Depends on:** [01 — Product MVP](../01-mvp-product.md)  
**Branch:** `feature/stripe-billing`

Domain foundation: how many events the user can create, without talking to the Stripe API yet.

---

## Goal

Persist billing state and expose a domain API (`Users::EventEntitlement` or similar) that answers: *can they create an event?*, *block reason*, *current tier*.

---

## ADR 0014 (prerequisite)

- [x] [ADR 0014](../../adr/0014-stripe-freemium-billing.md) — 3 free + R$ 10/event + R$ 100/year model; admin coupons; landing pricing; Stripe gem; grandfather
- [x] `docs/adr/README.md` and `docs/README.md` updated

---

## Data model (proposal)

| Table / column | Use |
|----------------|-----|
| `users.events_created_count` | Monotonic counter (increments in `Event` after_create) |
| `users.stripe_customer_id` | Stripe customer ID (nullable) |
| `users.billing_subscription_status` | Enum: `none`, `active`, `past_due`, `canceled` (or `subscriptions` table) |
| `event_creation_credits` _(optional)_ | Unused one-off event credits purchased — 1 row = 1 slot; consumed on create |

Alternative: `billing_subscriptions` + `billing_payments` tables for audit — preferable if admin needs history.

---

## Domain service

- [x] `Users::EventEntitlement` (`app/services/users/event_entitlement.rb`)
  - [x] `FREE_EVENT_LIMIT = 3`
  - [x] `can_create_event?` / `at_limit?` / `remaining_slots` / `active_event_count`
  - [ ] `block_reason` → `:subscription_required` | `:payment_required` | nil _(12b)_
  - [ ] `tier` → `:free` | `:subscriber` | `:pay_per_use` _(12d)_
- [x] Bypass for `user.admin?`
- [x] `EVENT_LIMIT_DISABLED=1` — turns off the limit in local dev (`.env.example`)
- [ ] Honor `BILLING_ENABLED` — Stripe paywall; today the limit is by **active events** (deleting frees a slot; see note below)
- [x] Integration: validation on `Event`, `Ability`, `EventsController`, banner on `events/index`

**Note (production MVP):** until Stripe (12d), the limit uses **active event count** (`user.events.count`) for post-deploy anti-abuse. At billing time, evolve to the historical counter `events_created_count` per ADR 0014.

---

## Migration / grandfather

- [ ] Data migration: `events_created_count = user.events.count` for existing users
- [ ] Users with count > 3: **do not** block existing events; next creation requires payment/subscription

---

## Integration with account deletion

- [ ] Document the contract for [11 — DeleteAccount](../11-account-deletion/11a-deletion-policy-and-service.md): cancel Stripe subscription before destroy (implementation in 12d)

---

## Tests

- [x] Service specs: 3 active limit, delete frees a slot, `EVENT_LIMIT_DISABLED`, admin bypass
- [x] Request/ability specs: block on `new`/`create`, banner on the list
- [ ] Historical counter does not decrement, unlimited subscriber _(12d)_

**Acceptance:** pure testable service with no Stripe HTTP calls.
