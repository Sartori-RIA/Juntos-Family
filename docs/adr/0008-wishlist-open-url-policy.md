# ADR 0008 — Wishlist accepts any store with security validation

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product / Engineering

## Context

Restricting the wishlist to three marketplaces (Amazon, Mercado Livre, Shopee) frustrates users who shop at Magalu, Americanas, local stores, or international sites. At the same time, user-generated URLs are a classic vector for phishing, malware, and abuse (e.g. links to `.sh`, executables, `javascript:`).

We need a clear policy: **open to stores**, **closed to dangerous content**.

## Decision

### URL acceptance (MVP and beyond)

- The user may add a link from **any store or product site** that passes security validation
- **Do not** reject a domain only because it is not on the affiliate list
- Affiliates apply **only** to marketplaces with a configured program ([ADR 0004](0004-brazil-marketplace-priority.md)); other URLs are stored and displayed as given (normalized)

### Items without a URL (amendment 2026-06-08)

- A link is **not required** — physical-store cases or a wish with no online page
- An item must have a **safe URL** or a textual **`description`** (product + where to buy)
- The URL validator **does not run** when `url` is blank
- Implementation: [plan 09a](../plans/09-wishlist-flexibility/09a-optional-url-store-items.md)

### Required validation (when there is a URL)

Every submitted URL goes through a validator before persist:

1. `http`/`https` scheme only
2. Public host — no localhost, private IPs, or link-local
3. Block dangerous path extensions (`.sh`, `.exe`, `.bat`, etc.)
4. Size limit; no embedded credentials
5. No server-side fetch/execution of the URL in the MVP

Implementation details: [guidelines/wishlist-url-security.md](../guidelines/wishlist-url-security.md)

### Rendering

External links with `target="_blank"`, `rel="noopener noreferrer nofollow"`. No generic proxy/redirect through Juntos.

### Separation of concerns

| Concern | Scope |
|---------|-------|
| **Accept URL on the wishlist** | Any safe store |
| **Monetize via affiliate** | Only ML, Shopee, Amazon BR (post product validation) |

## Consequences

### Positive

- Inclusive UX; users use their usual stores
- Reduced attack surface via validation + no server-side fetch
- Affiliates remain optional per marketplace

### Negative

- Validator needs maintenance (new abuse patterns)
- Phishing on lookalike legitimate domains (`https://mercad0livre.com.br`) — partial mitigation; education + future report
- HTTP allowed (if enabled) — less safety for who clicks

## Acceptance criteria

- [x] Generic store URL (e.g. Magalu) saved and displayed
- [x] Description-only item (physical store) saved without a URL
- [x] `javascript:`, `.sh`, localhost rejected with a clear message
- [x] Automated tests for accepted and blocked cases
- [x] ADR 0004 understood as **affiliate** scope, not a domain whitelist

## References

- [Wishlist URL security](../guidelines/wishlist-url-security.md)
- [ADR 0004 — Brazil affiliates](0004-brazil-marketplace-priority.md)
- [ADR 0006 — Product MVP](0006-mvp-product-scope.md)
