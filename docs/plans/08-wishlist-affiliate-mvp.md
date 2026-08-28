# Plan 08 — Wishlist with affiliates (post-validation)

**#:** 08  
**File:** `08-wishlist-affiliate-mvp.md`  
**Status:** waiting  
**Priority:** P3  
**Depends on:** [01 — Product MVP](./01-mvp-product.md), product validation, affiliate accounts  
**Branch:** `feature/wishlist-affiliates`

Technical plan to transform URLs into affiliate links. **Not part of the initial MVP** — implement after product validation.

See: [ADR 0007](../adr/0007-free-during-validation.md), [Product MVP](01-mvp-product.md) (Phase 5 — wishlist with validated URLs).

## Goal

Monetize wishlists by converting URLs from marketplaces with an affiliate program (ML, Shopee, Amazon BR). Other stores keep the original URL — see [ADR 0008](../adr/0008-wishlist-open-url-policy.md).

## Prerequisite

MVP Phase 5 complete: wishlist + `UrlSafetyValidator` + tests.

## Phases

### Phase 0 — Prerequisites

- [x] Product context documented
- [x] ADRs and guidelines published
- [x] Open URL policy ([ADR 0008](../adr/0008-wishlist-open-url-policy.md))
- [ ] Affiliate accounts and IDs: Mercado Livre, Shopee, Amazon BR
- [ ] Document affiliate parameters per marketplace (table below)

### Phase 1 — Affiliate fields

Extend `WishlistItem`:

| Field | Type | Notes |
|-------|------|-------|
| `affiliate_url` | string | null if marketplace has no program |
| `marketplace` | string | `mercado_livre`, `shopee`, `amazon_br`, `other` |

The URL always goes through `UrlSafetyValidator` **before** any transformation.

### Phase 2 — Affiliate service

```
app/services/affiliate/
  marketplace_detector.rb
  url_normalizer.rb
  affiliate_link_builder.rb
  mercado_livre_link_builder.rb
  shopee_link_builder.rb
  amazon_br_link_builder.rb
```

**Flow:**

```
URL input → UrlSafetyValidator → MarketplaceDetector
           → (if affiliate marketplace) Normalizer → LinkBuilder → affiliate_url
           → (if other) store normalized original only
```

### Phase 3 — Controllers

- Process affiliate on **create/update**, not on read
- Revalidate URL on update

### Phase 4 — UI

- Transparency notice ([guideline](../guidelines/affiliate-transparency.md))
- No aggressive visual change; the link stays discreet

### Phase 5 — Observability

- Log: affiliate conversion ok/fail, marketplace `other`
- Metrics per marketplace

## Affiliate parameters (placeholder)

> Do not commit secrets.

| Marketplace | Parameter(s) | Env credential |
|-------------|--------------|----------------|
| Mercado Livre | TBD | `AFFILIATE_ML_ID` |
| Shopee | TBD | `AFFILIATE_SHOPEE_ID` |
| Amazon BR | `tag` | `AFFILIATE_AMAZON_TAG` |

## Acceptance criteria

1. Magalu URL (no affiliate) still works as in the MVP
2. ML/Shopee/Amazon BR URL generates a distinct `affiliate_url`
3. Malicious URL rejected the same as the MVP
4. Tests: validator + detector + builders
5. Transparency notice visible

## Delivery

Plan **done** in one cycle — validator already exists from the MVP; this plan adds the affiliate layer without breaking generic stores.

## References

- [ADR 0004](../adr/0004-brazil-marketplace-priority.md)
- [ADR 0008](../adr/0008-wishlist-open-url-policy.md)
- [Wishlist URL security](../guidelines/wishlist-url-security.md)
- [Git workflow](../guidelines/git-workflow.md)
