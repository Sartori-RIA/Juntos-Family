# ADR 0002 — Hybrid revenue model (affiliates + premium)

**Status:** accepted (implementation post-validation)  
**Date:** 2026-06-08  
**Authors:** Product

> **Timeline:** Freemium and premium start after product validation. See [ADR 0007](0007-free-during-validation.md).

## Context

Pure subscriptions create an entry barrier and pressure casual users. Affiliates alone may not cover costs of power users who consume more resources. A hybrid model balances accessibility and sustainability.

## Decision

Adopt a **hybrid revenue model** with two complementary sources:

| Source | Audience | Role |
|--------|----------|------|
| Affiliate commissions | Free base / casual users | Sustains the free tier; scales with engagement |
| Optional premium subscription | Power users / frequent organizers | Advanced event features and customization |

### Premium — initial scope (reference, not immediate MVP)

- Advanced event customization
- Multiple simultaneous events
- Premium themes
- Advanced exclusions
- Historical memories / albums
- Event branding

Affiliates **do not replace** premium; each source serves a different user profile.

## Consequences

### Positive

- Free tier remains economically viable
- Premium captures value from those who need more control
- Diversification reduces dependence on a single source

### Negative

- Two billing/monetization systems to operate over time
- Need to communicate clearly what is free vs premium without confusing it with affiliates

## References

- [ADR 0001 — Affiliate strategy](0001-affiliate-monetization-strategy.md)
- [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)
