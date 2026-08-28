# Plan 12 — Stripe billing (freemium + pay-per-event) _(epic)_

**#:** 12  
**File:** `12-stripe-billing/README.md`  
**Status:** in progress _(12a anti-abuse foundation; Stripe pending)_  
**Priority:** P2  
**Depends on:** [01 — Product MVP](../01-mvp-product.md), [03 — Landing](../03-landing-google-meet.md), [07 — Admin](../07-admin-analytics-dashboard/README.md), [11 — Account deletion](../11-account-deletion/README.md), production deploy  
**Branch:** `feature/stripe-billing`  
**Backlog:** [BL-057](../99-backlog.md), [BL-051](../99-backlog.md)

Monetization via **Stripe** after the validation phase ([ADR 0007](../../adr/0007-free-during-validation.md)): free tier with an event limit; one-off per-event charge or **annual** subscription for unlimited events; **plans on the landing** and **coupons** via admin.

Complements (does not replace) [08 — Affiliates](../08-wishlist-affiliate-mvp.md) and [ADR 0002](../../adr/0002-hybrid-revenue-model.md).

---

## Business model

| Tier | Rule | Price |
|------|------|-------|
| **Free** | Up to **3 events** created per account (organizer) | R$ 0 |
| **One-off** | 4th event onward (no active subscription) | **R$ 10** per event (one-time payment) |
| **Annual subscription** | **Unlimited** events while the subscription is active (12 months) | **R$ 100** / year |

Event features (draw, wishlist, invites, Meet) stay the same across all tiers — billing limits **how many events are created**, it does not “degrade” features.

**Coupons:** partial discounts or a gift annual subscription (100% off, 1 use) — [12f](./12f-coupons-admin.md).

---

## Behavior today (MVP)

| Situation | Today |
|-----------|-------|
| Create event | Max **3 active events** per organizer (`Users::EventEntitlement`); deleting frees a slot; admin exempt; `EVENT_LIMIT_DISABLED=1` only in dev |
| Payment | None |
| Stripe | Not integrated |
| Landing | No pricing section |
| Coupons | None |

---

## Product decisions (close before coding)

| Decision | Proposed choice |
|----------|-----------------|
| What counts toward the limit | Events where the user is **organizer** (`events.user_id`) |
| Counting the 3 free | **Historical total** — increments on create; **does not** decrement when deleting an event (avoids abuse) |
| Existing users | **Grandfather:** anyone who already has >3 events keeps access; billing only on the **next** event created after billing is turned on |
| Active subscription | Ignores the limit and pay-per-event — creation allowed |
| One-off paid event | Unlocks **1** event creation after confirmed checkout (webhook) |
| Currency | **BRL** (`brl`) — Stripe Brazil |
| Gateway | **Stripe Checkout** (hosted) — minimum PCI in the app |
| Subscription | **Stripe Billing** — annual `subscription` (`interval: year`) + customer portal |
| Annual price | **R$ 100.00** / year — equals 10 one-off events |
| Renewal | Automatic at period end (cancelable in the portal); no trial in v1 |
| Landing | **#planos** section with 3 columns — [12e](./12e-landing-pricing.md) |
| Coupons | Stripe Promotion Codes; CRUD in **admin**; field on Checkout — [12f](./12f-coupons-admin.md) |
| Gift | 100% coupon on the annual price, `max_redemptions: 1`, duration `once` (1st year free) |
| Feature flag | `BILLING_ENABLED` (env) — off in dev/validation; `SHOW_PRICING_ON_LANDING=1` for preview |
| Admin ops | `admin?` accounts **exempt** from billing; can **create coupons** |
| ADR | [ADR 0014](../../adr/0014-stripe-freemium-billing.md) — accepted |

---

## Out of scope (epic v1)

- Monthly plan (annual only in v1)
- Coupons created by end users (admin only)
- Referral program
- Charge per participant or per draw
- Multiple subscription plans (Pro / Team)
- Apple/Google IAP (future native app)
- Automatic refund in the UI (via support / Stripe Dashboard in v1)
- Wishlist affiliates ([08](../08-wishlist-affiliate-mvp.md)) — separate epic

---

## Sub-plans

| # | Delivery | Priority | Status |
|---|----------|----------|--------|
| [12a](./12a-freemium-entitlements.md) | ADR 0014 + data model + entitlement rules | P2 | waiting |
| [12b](./12b-event-creation-paywall.md) | Gate on creation + upgrade UX + coupon field | P2 | waiting |
| [12c](./12c-stripe-pay-per-event.md) | One-off checkout R$ 10 / event + promo codes | P2 | waiting |
| [12d](./12d-stripe-subscription.md) | Annual subscription R$ 100 + portal + webhooks | P2 | waiting |
| [12e](./12e-landing-pricing.md) | Plans section on the landing | P2 | waiting |
| [12f](./12f-coupons-admin.md) | Coupons / gifts — admin dashboard + Stripe | P2 | waiting |

**Suggested order:** 12a → 12e (can parallel with 12b) → 12c + 12d → 12f (coupons after base checkout)

---

## Definition of done (minimum epic)

- [x] ADR 0014 accepted
- [ ] Sub-plans 12a–12f done
- [ ] `BILLING_ENABLED=0` by default; documented in `.env.example` and deploy
- [ ] Landing shows plans when billing or preview is on ([12e](./12e-landing-pricing.md))
- [ ] Admin creates and deactivates coupons; 1-use annual gift in test mode ([12f](./12f-coupons-admin.md))
- [ ] Stripe webhooks verified (signature) + idempotency
- [ ] Account deletion ([11](../11-account-deletion/README.md)) cancels the Stripe subscription before destroy
- [ ] i18n pt-BR, en, es — landing pricing, paywall, admin coupons, My account
- [ ] Request/service specs on critical flows
- [ ] Smoke in Stripe **test mode** documented in the PR

---

## References

- [ADR 0014 — Stripe freemium](../../adr/0014-stripe-freemium-billing.md)
- [ADR 0002 — Hybrid model](../../adr/0002-hybrid-revenue-model.md)
- [ADR 0007 — Free during validation](../../adr/0007-free-during-validation.md)
- [03 — Landing](../03-landing-google-meet.md) — `app/views/landing/show.html.erb`
- [07 — Admin](../07-admin-analytics-dashboard/README.md)
- [Monetization UX](../../guidelines/monetization-ux.md)
- [deploy-railway.md](../../guidelines/deploy-railway.md) — production env vars
- Stripe: [Checkout](https://stripe.com/docs/payments/checkout), [Billing](https://stripe.com/docs/billing), [Coupons](https://stripe.com/docs/billing/subscriptions/coupons), [Promotion codes](https://stripe.com/docs/billing/subscriptions/promotion-codes), [Webhooks](https://stripe.com/docs/webhooks)
