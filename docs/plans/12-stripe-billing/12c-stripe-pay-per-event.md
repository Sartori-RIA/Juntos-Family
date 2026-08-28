# Sub-plan 12c — One-off checkout (R$ 10 / event)

**#:** 12c  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** waiting  
**Priority:** P2  
**Depends on:** [12a](./12a-freemium-entitlements.md), [12b](./12b-event-creation-paywall.md)  
**Branch:** `feature/stripe-billing`

One-time payment via Stripe Checkout to unlock creation of **one** event.

---

## Goal

Organizer on the paywall clicks "Pay R$ 10" → Stripe Checkout → webhook confirms → user redirected to `events#new` with a consumable credit.

---

## Stripe (test mode first)

- [ ] Product/Price in the Dashboard: `event_single_brl` — **R$ 10.00** one-time
- [ ] Env: `STRIPE_SECRET_KEY`, `STRIPE_PUBLISHABLE_KEY`, `STRIPE_WEBHOOK_SECRET`, `STRIPE_PRICE_EVENT_SINGLE_ID`
- [ ] `Billing::StripeCustomer.find_or_create_for(user)` — persists `stripe_customer_id`

---

## Checkout flow

- [ ] `Billing::Checkout::SingleEvent` — creates Session `mode: payment`
  - `success_url` → `/events/new?checkout=success`
  - `cancel_url` → `/billing/upgrade?checkout=canceled`
  - `client_reference_id` or metadata: `user_id`, `purpose: single_event`
  - `allow_promotion_codes: true`; `discounts` if promo is valid ([12f](./12f-coupons-admin.md))
- [ ] Controller `Billing::CheckoutsController#create` — POST starts session, external redirect

---

## Webhook

- [ ] `POST /webhooks/stripe` — verify Stripe signature
- [ ] `checkout.session.completed` (payment) → grant 1 credit or `pending_event_creation` flag
- [ ] Idempotency by `stripe_event_id` (`stripe_webhook_events` table or similar)
- [ ] Async job to process the webhook (Solid Queue)

---

## Credit consumption

- [ ] On successful event creation: decrement credit / mark payment as `consumed`
- [ ] If the user abandons `events#new` after paying: credit remains until used (does not expire in v1)

---

## Tests

- [ ] Service spec with Stripe mock (`stripe-ruby-mock` or stubs)
- [ ] Request spec webhook with fixture payload
- [ ] Request spec happy-path checkout → create event

**Acceptance:** test-mode payment unlocks exactly one event creation.
