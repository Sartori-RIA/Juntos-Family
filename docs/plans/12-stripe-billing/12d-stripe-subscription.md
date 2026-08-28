# Sub-plan 12d — Annual subscription + portal + lifecycle

**#:** 12d  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** waiting  
**Priority:** P2  
**Depends on:** [12a](./12a-freemium-entitlements.md), [12c](./12c-stripe-pay-per-event.md) _(shared Stripe customer)_  
**Branch:** `feature/stripe-billing`

**Annual** plan (R$ 100/year) with unlimited events; customer portal; lifecycle webhooks.

---

## Goal

Alternative to pay-per-event: recurring **annual** subscription that removes the 3-event limit while **active** (renews every 12 months).

**Break-even:** 10 one-off events × R$ 10 = R$ 100 — organizers with more than ~10 events/year prefer the annual plan.

---

## Stripe product

- [ ] Recurring Price `subscription_unlimited_yearly_brl` — **R$ 100.00** / year (`interval: year`)
- [ ] Env: `STRIPE_PRICE_SUBSCRIPTION_YEARLY_ID`
- [ ] Trial: **no trial** in v1

---

## Subscription checkout

- [ ] `Billing::Checkout::Subscription` — Session `mode: subscription`
- [ ] Same Stripe customer as 12c
- [ ] `allow_promotion_codes: true`; annual gift via 100% promo ([12f](./12f-coupons-admin.md))
- [ ] Success → My account with confirmation + renewal date

---

## Webhooks (in addition to 12c)

| Stripe event | Action |
|--------------|--------|
| `customer.subscription.created` | `billing_subscription_status = active`; persist `current_period_end` |
| `customer.subscription.updated` | Sync status (active, past_due, canceled) + renewal |
| `customer.subscription.deleted` | `canceled` — back to the 3-free rule + paywall on the 4th **new** one |
| `invoice.payment_failed` | `past_due` + optional email (queue) |

---

## Customer Portal

- [ ] Link in My account → Stripe Customer Portal (cancel, update card, see next charge)
- [ ] `Billing::PortalSession.create_for(user)`

---

## My account

- [ ] **Plan and billing** section: current tier, validity (“renews on DD/MM/YYYY”), buttons subscribe annual / manage / pay one-off event
- [ ] Copy highlights: “R$ 100/year — unlimited events” vs “R$ 10 per event”

---

## Account deletion ([11](../11-account-deletion/README.md))

- [ ] `Users::DeleteAccount` — before destroy: `Stripe::Subscription.cancel` if active
- [ ] Spec: Stripe cancel mock called

---

## Admin ([07](../07-admin-analytics-dashboard/README.md))

- [ ] Optional metric: ARR, active subscribers, one-off paid events — nice-to-have post-v1

---

## Tests

- [ ] Webhook fixtures for subscription lifecycle (create, annual renewal, cancel)
- [ ] Entitlement: `active` → unlimited; `canceled` after period end → 3-event limit reapplies to **new** events

**Acceptance:** annual subscriber creates events without a paywall during the paid period; cancellation at cycle end does not delete existing events.
