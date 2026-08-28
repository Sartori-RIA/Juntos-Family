# ADR 0014 — Stripe billing (event-based freemium)

## Status

accepted

## Context

[ADR 0007](0007-free-during-validation.md) kept the product 100% free during MVP validation. With epics 01–11 delivered, the platform needs direct revenue that **does not degrade** the social experience or confuse users with affiliates ([ADR 0002](0002-hybrid-revenue-model.md)).

Product requirements (stakeholder):

| Tier | Rule |
|------|------|
| Free | Up to **3 events** created per organizer |
| One-off | **R$ 10** per event (4th onward) |
| Annual | **R$ 100/year** — unlimited events in the period |

Additional requirements:

- **Transparency:** plans section on the [landing](../plans/03-landing-google-meet.md) before sign-up
- **Coupons:** discounts and gift subscriptions, created from the [admin dashboard](../plans/07-admin-analytics-dashboard/README.md)
- **LGPD (Brazilian data-protection law):** cancel the Stripe subscription on [account deletion](../plans/11-account-deletion/README.md)
- **Gradual rollout:** turn billing on without blocking local development

[Plan 12](../plans/12-stripe-billing/README.md) details implementation in sub-plans 12a–12f.

## Decision

### 1. Commercial model

- Charge by **number of events created** by the organizer — **not** by participant, draw, or event feature
- Features (draw, wishlist, invites, Meet) are **identical** across all tiers
- Currency **BRL**; fixed prices: R$ 10 (one-time) and R$ 100/year (subscription)
- **Monthly** plan out of v1 scope; annual cycle only

### 2. Entitlements (domain)

- Counter `users.events_created_count` — increments in `Event` `after_create` when `user_id` is the organizer; **does not decrement** when an event is deleted
- Free limit: `FREE_EVENT_LIMIT = 3`
- **Grandfather:** in the migration, `events_created_count = events.count` per user; people who already have existing events do not lose access — billing only on the **next** creation after `BILLING_ENABLED=1`
- **Active** Stripe subscription → unlimited creation
- One-off event credit → +1 creation after `checkout.session.completed` (payment)
- Service `Billing::Entitlement` (or `Users::EventEntitlement`) centralizes the rules
- `admin?` accounts are exempt from billing

### 3. Stripe (infrastructure)

- Gateway: **Stripe Checkout** (hosted) — `mode: payment` (one-off) and `mode: subscription` (annual)
- Official **`stripe`** gem; thin Rails services in `app/services/billing/` — **no** `pay` gem in v1 (less abstraction, explicit webhook control)
- `users.stripe_customer_id` — created on demand before the first checkout
- Prices in the Stripe Dashboard (test + live): `STRIPE_PRICE_EVENT_SINGLE_ID`, `STRIPE_PRICE_SUBSCRIPTION_YEARLY_ID`
- **Customer Portal** to manage subscription and card
- Webhook `POST /webhooks/stripe` — signature verification required; processing in a job; idempotency table by `stripe_event_id`

### 4. Feature flags (env)

| Variable | Default | Effect |
|----------|---------|--------|
| `BILLING_ENABLED` | `0` | `0` → no paywall, entitlement always allows |
| `SHOW_PRICING_ON_LANDING` | `0` | `1` → show the #planos section on the landing even with billing off |

### 5. Landing — plans section

- Partial `landing/_pricing.html.erb` — three columns (free / one-off / annual)
- Visible when `BILLING_ENABLED=1` **or** `SHOW_PRICING_ON_LANDING=1`
- Anonymous CTAs → sign-up; checkout **not** on the landing without an authenticated session
- Anchor `#planos`; i18n in `config/locales/views/landing/`
- Tone aligned with [monetization-ux.md](../guidelines/monetization-ux.md) — informative, no fake urgency

### 6. Paywall and My account

- Block in `EventsController#create` (and `new` with redirect) when entitlement is denied
- Screen `billing/upgrade` with options R$ 10 vs R$ 100/year + coupon field + `?promo=CODE` support
- My account: tier, “X of 3” counter, subscription validity, link to the Stripe portal

### 7. Coupons and gifts (admin)

- Source of truth: **Stripe Coupons + Promotion Codes**
- Local mirror `billing_promotion_codes` for listing and audit in admin
- CRUD in `admin/billing/promotion_codes` — `admin?` only
- v1 types: % discount, fixed-amount discount (BRL), **annual gift** (100% off, `max_redemptions: 1`, `duration: once`)
- Checkout: `allow_promotion_codes: true`; pre-apply via `discounts` when `?promo=` is valid
- Gift: first year free; renewal at the end of 12 months charges R$ 100 if the user did not cancel in the portal

### 8. Lifecycle and deletion

- Minimum webhooks: `checkout.session.completed`, `customer.subscription.*`, `invoice.payment_failed`
- `Users::DeleteAccount` cancels an active Stripe subscription before `destroy` of the user
- Refunds: manual support via Stripe Dashboard in v1

### 9. Post-validation activation

Billing only goes to production when the stakeholder turns off phase 1 of [ADR 0007](0007-free-during-validation.md) — validation criteria remain TBD; implementation can be merged with `BILLING_ENABLED=0`.

## Consequences

### Positive

- Predictable revenue aligned with frequent organizers (annual break-even ≈ 10 one-off events)
- Stripe Checkout reduces PCI scope in the Rails monolith
- Feature flag allows a safe deploy and a pricing preview on the landing
- Admin coupons cover gifts and campaigns without code changes
- Limit by events created is simple to explain and audit

### Negative

- Monotonic counter may frustrate people who delete test events — accepted as anti-abuse
- Two payment flows (one-off + subscription) + coupons increase the test surface
- Dependence on Stripe Brazil (account, webhooks; tax invoices handled outside the app)
- Webhook ↔ local state sync requires idempotency and monitoring (Sentry)
- Affiliates ([ADR 0001](0001-affiliate-monetization-strategy.md)) remain a separate epic — two revenue themes to communicate

## Alternatives considered

| Alternative | Reason for rejection |
|-------------|----------------------|
| Gem `pay` (Jumpstart) | Useful but opaque abstraction for coupons + custom one-off credit |
| Charge per participant | Hard to explain; penalizes large casual events |
| Monthly subscription | Stakeholder chose annual R$ 100 |
| Coupons only in the Stripe Dashboard | No gift flow operable by the product admin |
| Paywall on the landing without login | Orphan Checkout sessions; worse conversion |
| Decrement the counter when deleting an event | Trivial abuse (create/delete in a loop) |
| Distinct “premium” features per tier | v1 scope is quantity limit only — aligns with ADR 0002 without confusing affiliates |

## References

- [Plan 12 — Stripe billing](../plans/12-stripe-billing/README.md)
- [ADR 0002 — Hybrid model](0002-hybrid-revenue-model.md)
- [ADR 0007 — Free during validation](0007-free-during-validation.md)
- [ADR 0013 — Admin analytics](0013-admin-analytics-policy.md)
- [Monetization UX](../guidelines/monetization-ux.md)
- [Railway deploy](../guidelines/deploy-railway.md)
- [Stripe Checkout](https://stripe.com/docs/payments/checkout) · [Billing](https://stripe.com/docs/billing) · [Promotion codes](https://stripe.com/docs/billing/subscriptions/promotion-codes)
