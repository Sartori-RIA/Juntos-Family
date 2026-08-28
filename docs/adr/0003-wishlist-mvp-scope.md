# ADR 0003 — Wishlist MVP scope with affiliates

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product / Engineering

## Context

We need to deliver value quickly (working wishlist + affiliate monetization) without over-engineering. Complex ecommerce integrations, scraping, or catalog APIs delay launch without proving the revenue hypothesis.

## Decision

### In scope — MVP

**User can:**

- Add items to the wishlist
- Paste an external product URL
- Optionally set a price range
- Optionally add notes

**System must:**

- Detect the marketplace domain
- Generate an affiliate URL (parameter injection)
- Normalize and persist the affiliate URL
- Render the link on the wishlist (no rich preview in the MVP)

### Out of scope — MVP

- Product preview cards (image, title, estimated price)
- Gift suggestions / curation by interests
- Categories, priorities, "most wanted"
- Deep integrations with marketplace APIs
- Scraping of product metadata
- Checkout or cart inside Juntos

## Consequences

### Positive

- Short time-to-market
- Reduced attack surface (security, compliance)
- Revenue validation before investing in previews and suggestions

### Negative

- Less rich UX until phase 2 (raw links vs visual cards)
- Lower potential conversion without price/image preview

## MVP exit criteria

- [ ] User adds an item with a valid store URL (any safe domain)
- [ ] Stored URL is the affiliate version when the marketplace is supported; otherwise the normalized original
- [ ] Wishlist visitor opens the link and completes the purchase flow on the marketplace
- [ ] Transparency notice visible per guideline
- [ ] Malicious or invalid URLs rejected ([guidelines/wishlist-url-security.md](../guidelines/wishlist-url-security.md))

## References

- [ADR 0008 — Open URLs](0008-wishlist-open-url-policy.md)
- [Plan — MVP](../plans/08-wishlist-affiliate-mvp.md)
