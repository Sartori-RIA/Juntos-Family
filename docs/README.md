# Documentation — Juntos Family

Central index of product context, architecture decisions, guidelines, and implementation plans.

> **Language:** AI-facing documentation in **English**; code in **English** — [guidelines/language-conventions.md](guidelines/language-conventions.md)  
> **Rule:** code changes must align with ADRs and guidelines. Significant new decisions → ADR before implementation.  
> **Deliveries:** complete phases, short commits — [guidelines/git-workflow.md](guidelines/git-workflow.md)

## Structure

| Folder | Purpose |
|--------|---------|
| [`context/`](context/) | Business and product context (stakeholder source of truth) |
| [`adr/`](adr/) | Architecture Decision Records — recorded decisions |
| [`guidelines/`](guidelines/) | UX, product, and transparency principles |
| [`plans/`](plans/) | Implementation plans and technical roadmap |

## Context

| Document | Description |
|----------|-------------|
| [**Juntos — Project Overview**](context/juntos-project-overview.md) | Overview, MVP, stack, metrics, positioning |
| [Affiliate Wishlist Monetization](context/affiliate-wishlist-monetization.md) | Affiliate monetization (post-validation) |

## ADRs

### Product & architecture

| ADR | Title | Status |
|-----|-------|--------|
| [0005](adr/0005-rails-monolith-architecture.md) | Rails monolith architecture | accepted |
| [0006](adr/0006-mvp-product-scope.md) | Product MVP scope | accepted |
| [0007](adr/0007-free-during-validation.md) | Free during the validation phase | accepted |
| [0008](adr/0008-wishlist-open-url-policy.md) | Wishlist: any store + security validation | accepted |
| [0009](adr/0009-devise-argon2-authentication.md) | Devise + devise-argon2 | accepted |
| [0010](adr/0010-cancancan-authorization.md) | CanCanCan authorization | accepted |
| [0011](adr/0011-google-oauth-sign-in.md) | Google Sign-In (OAuth 2.0) | accepted |
| [0012](adr/0012-google-calendar-oauth-tokens.md) | Google Calendar OAuth tokens (Meet) | accepted |
| [0013](adr/0013-admin-analytics-policy.md) | Admin dashboard and first-party analytics | accepted |
| [0014](adr/0014-stripe-freemium-billing.md) | Stripe billing (event-based freemium) | accepted |

### Monetization (post-validation)

| ADR | Title | Status |
|-----|-------|--------|
| [0001](adr/0001-affiliate-monetization-strategy.md) | Wishlist affiliate monetization | accepted |
| [0002](adr/0002-hybrid-revenue-model.md) | Hybrid revenue model | accepted |
| [0003](adr/0003-wishlist-mvp-scope.md) | Wishlist + affiliates technical scope | accepted |
| [0004](adr/0004-brazil-marketplace-priority.md) | Brazil affiliate priority (not a URL whitelist) | accepted |

## Guidelines

### Product & UX

- [Product philosophy](guidelines/product-philosophy.md)
- [UX principles](guidelines/ux-principles.md)
- [Monetization UX](guidelines/monetization-ux.md)
- [Affiliate transparency](guidelines/affiliate-transparency.md)

### Engineering & process

- [Language conventions](guidelines/language-conventions.md) — docs EN, code EN
- [Git workflow](guidelines/git-workflow.md) — short commits, complete deliveries
- [Ruby & Rails standards](guidelines/ruby-rails-standards.md) — Rails Guide, RuboCop, Brakeman, bundler-audit
- [Stack preferences](guidelines/stack-preferences.md) — Argon2, RSpec, Active Storage
- [I18n structure](guidelines/i18n-structure.md)
- [Wishlist URL security](guidelines/wishlist-url-security.md)
- [Railway deploy](guidelines/deploy-railway.md)

## Plans

Full index with status: [**docs/plans/README.md**](plans/README.md)

| # | Plan | Status | Phase |
|---|------|--------|-------|
| 01 | [**Product MVP**](plans/01-mvp-product.md) | done | events, draw, wishlist, emails |
| 02 | [CanCanCan](plans/02-cancancan-authorization/README.md) | done | authorization + hardening |
| 03 | [Landing, Google Sign-In, and Meet](plans/03-landing-google-meet.md) | done | landing, OAuth, manual Meet |
| 04 | [Google account linking](plans/04-google-account-linking/README.md) | done | link / unlink / onboarding |
| 05 | [Automatic Meet (Calendar API)](plans/05-google-meet-calendar-api/README.md) | done | Meet via API |
| 06 | [Post-draw notifications](plans/06-post-draw-rsvp-wishlist-notifications/README.md) | done | wishlist + RSVP after draw |
| 07 | [Admin dashboard & analytics](plans/07-admin-analytics-dashboard/README.md) | done | metrics and ops |
| 08 | [Wishlist with affiliates](plans/08-wishlist-affiliate-mvp.md) | waiting | post-validation |
| 09 | [Flexible wishlist + cap](plans/09-wishlist-flexibility/README.md) | done | optional URL, gift cap |
| 10 | [Email templates](plans/10-email-templates.md) | done | brand layout |
| 11 | [Account deletion](plans/11-account-deletion/README.md) | done | LGPD (Brazilian data-protection law) |
| 12 | [Stripe billing](plans/12-stripe-billing/README.md) | waiting | landing · admin coupons · 3 free · R$ 10 · R$ 100/year |
| 99 | [Backlog](plans/99-backlog.md) · [Roadmap](plans/99-future-enhancements.md) | index | queue + vision |

**Status values:** `waiting` · `in progress` · `done` — see [plans/README.md](plans/README.md).

## How to contribute documentation

1. **New business context** → `docs/context/`
2. **Architectural or product decision** → new ADR in `docs/adr/`
3. **UX principle or rule** → `docs/guidelines/`
4. **Implementation plan** → `docs/plans/`
