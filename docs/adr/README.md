# Architecture Decision Records (ADRs)

Record of architectural and product decisions relevant to Juntos Family.

## Format

Each ADR follows this structure:

1. **Status** — proposed | accepted | superseded | deprecated
2. **Context** — Problem or opportunity
3. **Decision** — What was decided
4. **Consequences** — Positive and negative impacts and trade-offs
5. **References** — Links to related context, plans, or ADRs

## Numbering

- `0001`, `0002`, … — sequential, zero-padded
- Title in kebab-case in the filename

## Index

### Product & architecture

| ADR | Title | Status |
|-----|-------|--------|
| [0005](0005-rails-monolith-architecture.md) | Rails monolith architecture | accepted |
| [0006](0006-mvp-product-scope.md) | Product MVP scope | accepted |
| [0007](0007-free-during-validation.md) | Free during the validation phase | accepted |
| [0008](0008-wishlist-open-url-policy.md) | Wishlist: any store + security | accepted |
| [0009](0009-devise-argon2-authentication.md) | Devise + devise-argon2 | accepted |
| [0010](0010-cancancan-authorization.md) | CanCanCan authorization | accepted (planned) |
| [0011](0011-google-oauth-sign-in.md) | Google Sign-In (OAuth 2.0) | accepted |
| [0012](0012-google-calendar-oauth-tokens.md) | Google Calendar OAuth tokens (Meet) | accepted |
| [0013](0013-admin-analytics-policy.md) | Admin dashboard and first-party analytics | accepted |
| [0014](0014-stripe-freemium-billing.md) | Stripe billing (event-based freemium) | accepted |

### Monetization (post-validation)

| ADR | Title | Status |
|-----|-------|--------|
| [0001](0001-affiliate-monetization-strategy.md) | Wishlist affiliate monetization | accepted |
| [0002](0002-hybrid-revenue-model.md) | Hybrid revenue model | accepted |
| [0003](0003-wishlist-mvp-scope.md) | Wishlist + affiliates technical scope | accepted |
| [0004](0004-brazil-marketplace-priority.md) | Brazil affiliate priority | accepted |

## Creating a new ADR

1. Copy the structure of an existing ADR
2. Increment the number
3. Open a PR or discuss before marking as **accepted**
4. Update this index and [`docs/README.md`](../README.md)
