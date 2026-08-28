# ADR 0001 — Monetization via affiliate programs on wishlists

**Status:** accepted (implementation post-validation)  
**Date:** 2026-06-08  
**Authors:** Product / Engineering

> **Timeline:** Not part of the validation MVP. See [ADR 0007 — Free during validation](0007-free-during-validation.md).

## Context

Juntos needs a sustainable revenue source that does not depend exclusively on subscriptions or aggressive monetization. Users already add product links to wishlists to make gift purchases easier for family and friends — natural behavior aligned with the platform's social purpose.

Integrating affiliate links into that existing flow captures commissions without turning the product into a marketplace or an ad experience.

See also: [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)

## Decision

Adopt **wishlist affiliate monetization** as one of the central revenue strategies:

1. Users paste product URLs from supported marketplaces into the wishlist
2. The system detects the marketplace and transforms the URL into an affiliate link
3. Participants buy as usual; Juntos receives a commission on completed purchases
4. The process must be **transparent but discreet** — invisible to most users on the main flow

## Consequences

### Positive

- Revenue scales with organic platform use (especially on holidays)
- Reduces pressure on subscription pricing
- Keeps the free tier attractive
- Aligns monetization with real user behavior

### Negative / risks

- Dependence on third-party affiliate programs (terms, rates, availability)
- Need for legal compliance and transparency (LGPD (Brazilian data-protection law), disclosure)
- Risk of negative perception if the implementation feels like a "hidden sale"

### Accepted trade-offs

- **Do not** build deep ecommerce integrations in the MVP — only domain detection + affiliate parameter injection
- **Do not** show banners, pop-ups, or aggressive commercial CTAs
- Product preview (image, price) is **out** of MVP scope

## References

- [ADR 0003 — MVP scope](0003-wishlist-mvp-scope.md)
- [Guideline — Monetization UX](../guidelines/monetization-ux.md)
- [Plan — Wishlist MVP](../plans/08-wishlist-affiliate-mvp.md)
