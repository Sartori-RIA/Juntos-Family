# ADR 0004 — Brazil affiliate priority (not a URL whitelist)

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product

> **Scope:** This ADR defines where to **transform** links into affiliates. URL **acceptance** on the wishlist is any safe store — see [ADR 0008](0008-wishlist-open-url-policy.md).

## Context

Juntos initially focuses on a Brazilian audience. Affiliate programs, gift-purchase volume, and user familiarity vary by marketplace. Concentrating **commercial integration** effort reduces complexity and maximizes revenue chance.

## Decision

For **automatic transformation into an affiliate link** (post-validation phase), prioritize:

| Marketplace | Expected domains (reference) |
|-------------|------------------------------|
| Mercado Livre | `mercadolivre.com.br`, `produto.mercadolivre.com.br`, … |
| Shopee | `shopee.com.br`, … |
| Amazon Brasil | `amazon.com.br`, … |

Other domains **remain allowed on the wishlist** ([ADR 0008](0008-wishlist-open-url-policy.md)) — stored without affiliate transformation.

### Prioritization criteria (recorded)

- Brazilian user base
- Affiliate programs accessible to Juntos
- High gift-purchase frequency

## Consequences

### Positive

- Three well-tested URL adapters vs dozens of fragile ones
- Alignment with LGPD (Brazilian data-protection law) and local operations
- Focus on gift season (Christmas, birthdays)

### Negative

- Users with international links do not monetize in the MVP
- Maintenance when marketplaces change URL formats/affiliate parameters

## Next steps (pre-implementation)

- [ ] Sign-up / credentials in each marketplace's affiliate program
- [ ] Document the affiliate-parameter format per platform (see MVP plan)
- [x] URLs without affiliate: original validated ([ADR 0008](0008-wishlist-open-url-policy.md))

## References

- [Plan — MVP](../plans/08-wishlist-affiliate-mvp.md)
- [ADR 0008 — Open URLs](0008-wishlist-open-url-policy.md)
