# ADR 0007 — Free during the validation phase

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product

## Context

Before monetizing, Juntos needs to validate demand, sharing behavior, UX, and organic growth. Premature billing or commercial integration distorts metrics and adds complexity.

There are two documented future monetization views:

1. **Freemium / pay-per-event** — [context/juntos-project-overview.md](../context/juntos-project-overview.md)
2. **Wishlist affiliates + premium** — [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)

Both are compatible in later phases.

## Decision

### Phase 1 — Validation (MVP launch)

- Product **100% free**
- No paywall, no affiliates, no premium
- Wishlist stores **original** URLs (no affiliate transformation)
- Focus on metrics: invites/event, events created, completed draws, seasonal retention

### Phase 2 — Post-validation (criteria TBD)

Turn on monetization when validation hits thresholds defined by the stakeholder (e.g. N events/month, invite rate, retention).

Options to evaluate then:

| Model | When it makes sense |
|-------|---------------------|
| Freemium ($2–5/month) | Power users, multiple events, themes |
| Pay-per-event | Large events above X participants |
| Wishlist affiliates | Organic scale; sustains the free tier |
| Hybrid | [ADR 0002](0002-hybrid-revenue-model.md) |

## Consequences

### Positive

- Simpler, faster MVP (no billing, no affiliate programs)
- Pure UX to measure product-market fit
- Infra stays cheap

### Negative

- Zero revenue during validation
- Light rework when turning affiliates on later (service already planned in [plans/08-wishlist-affiliate-mvp.md](../plans/08-wishlist-affiliate-mvp.md))

## Recommended implementation order

1. Complete product MVP (events, draw, simple wishlist) — **now**
2. Measure and validate
3. Wishlist affiliates — **first suggested monetization** (low friction)
4. Premium / freemium — as demand warrants → [ADR 0014](0014-stripe-freemium-billing.md) + [plan 12](../plans/12-stripe-billing/README.md)

## References

- [ADR 0001 — Affiliates](0001-affiliate-monetization-strategy.md) (future)
- [ADR 0002 — Hybrid](0002-hybrid-revenue-model.md) (future)
- [ADR 0014 — Stripe freemium](0014-stripe-freemium-billing.md) (post-validation implementation)
- [Plan — Product MVP](../plans/01-mvp-product.md)
