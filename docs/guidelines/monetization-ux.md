# Monetization UX

Guidelines for implementing revenue (affiliates and premium) without compromising product identity.

## Principles

### 1. Invisible on the happy path

URL-to-affiliate-link transformation happens **on the server**, with no extra UI in the add-item flow. The user pastes the link; the system handles the rest.

### 2. Never spammy

Forbidden in the MVP and beyond:

- Promotional banners on wishlists
- "Buy now" pop-ups
- Aggressive badges ("DEAL", "BUY")
- Reordering items by commission
- Unsolicited product suggestions

### 3. Never ad-driven

A wishlist is not ad space. Items come **only** from the list owner (MVP). Algorithmic curation is out of initial scope.

### 4. Convenience > conversion

The UX goal is to help the gift buyer open the right product — not to maximize clicks at any cost.

## Interface patterns (MVP)

| Element | Guideline |
|---------|-----------|
| Item link | User text or optional title; opens the affiliate URL in a new tab |
| Add item | URL field + optionals (price range, notes); no commercial wizard |
| Item list | Order defined by the user; no paid highlighting |
| Invalid URL error | Clear message, neutral tone, no upsell |

## Voice

- Neutral and informative in errors and notices
- Avoid sales language ("don't miss this", "limited offer")
- Keep the rest of the app's warm tone in social copy

## Premium and per-event billing

Implementation plan: [12 — Stripe billing](../plans/12-stripe-billing/README.md) · [ADR 0014](../adr/0014-stripe-freemium-billing.md) (3 free events · R$ 10/event · R$ 100/year unlimited).

- Visually separate subscription benefits from affiliate monetization
- Free users **must not** feel that the wishlist is a "degraded version"
- Affiliates sustain free; the subscription removes the **event limit**, not basic event features
- Paywall on creating the 4th event — informative tone, two clear options (R$ 10 one-off vs R$ 100/year)
- Landing **Plans** section before sign-up — same pricing table, no fake urgency
- Coupons only via admin or a checkout code — never a "limited offer" pop-up

## Checklist before shipping

- [ ] Flow tested with no elements that look like ads
- [ ] Transparency notice present (see [affiliate-transparency.md](affiliate-transparency.md))
- [ ] Links open an external marketplace (no iframe/in-app checkout)
- [ ] No invasive tracking beyond what affiliates require

## References

- [Product philosophy](product-philosophy.md)
- [Affiliate transparency](affiliate-transparency.md)
- [ADR 0001](../adr/0001-affiliate-monetization-strategy.md)
