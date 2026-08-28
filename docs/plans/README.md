# Plans — Juntos Family

Index of implementation plans. Each document is self-contained: goal, phases, checkboxes, and acceptance criteria.

**AI assistants:** read [AGENTS.md](../../AGENTS.md) and the active plan/sub-plan before coding.  
**Actionable backlog:** [99-backlog.md](./99-backlog.md)  
**New plan:** copy [TEMPLATE.md](./TEMPLATE.md)

**Workflow:** update status and checkboxes **in the same PR** — [git-workflow.md](../guidelines/git-workflow.md#plan-tracking)

## File convention

| Pattern | Example | Use |
|---------|---------|-----|
| `NN-slug/` | `04-google-account-linking/` | **Epic with sub-plans** — `README.md` = epic index |
| `NN-slug.md` | `01-mvp-product.md` | **Single plan** (no subfolder) |
| `NNx-slug.md` | `04a-google-link-my-account.md` | **Sub-plan** — inside the epic folder |
| `99-backlog.md` | — | Prioritized queue (`BL-###`) |
| `99-future-enhancements.md` | — | Thematic roadmap |
| Root `README.md`, `TEMPLATE.md` | — | Meta-documentation |

**Rule:** epic = folder + `README.md`; sub-plans = files in the same folder. Simple plans (01, 03, 08) live at the root of `docs/plans/`.

```
docs/plans/
├── README.md
├── 01-mvp-product.md
├── 02-cancancan-authorization/
├── 03-landing-google-meet.md
├── 04-google-account-linking/
├── 05-google-meet-calendar-api/
├── 06-post-draw-rsvp-wishlist-notifications/
├── 07-admin-analytics-dashboard/
├── 08-wishlist-affiliate-mvp.md
├── 09-wishlist-flexibility/
├── 10-email-templates.md
├── 11-account-deletion/
├── 12-stripe-billing/
├── 99-backlog.md
└── 99-future-enhancements.md
```

## Epics and sub-plans

### 01–03 — Foundation (done)

| # | Plan | Status |
|---|------|--------|
| 01 | [Product MVP](./01-mvp-product.md) | done |
| 02 | [CanCanCan](./02-cancancan-authorization/README.md) | done |
| ↳ 02e | [Hardening](./02-cancancan-authorization/02e-authorization-hardening.md) | done |
| 03 | [Landing + Google + manual Meet](./03-landing-google-meet.md) | done |

### 04 — Google linking (done)

| # | Sub-plan | Status |
|---|----------|--------|
| 04 | [Epic](./04-google-account-linking/README.md) | done |
| 04a | [Link in My account](./04-google-account-linking/04a-google-link-my-account.md) | done |
| 04b | [Unlink](./04-google-account-linking/04b-google-unlink.md) | done |
| 04c | [Login flow](./04-google-account-linking/04c-google-link-login-flow.md) | done |
| 04d | [Onboarding copy](./04-google-account-linking/04d-google-link-onboarding-copy.md) | done |

### 05 — Meet Calendar API (done)

| # | Sub-plan | Status |
|---|----------|--------|
| 05 | [Epic](./05-google-meet-calendar-api/README.md) | done |
| 05a | [ADR + tokens](./05-google-meet-calendar-api/05a-calendar-tokens-adr.md) | done |
| 05b | [Calendar OAuth](./05-google-meet-calendar-api/05b-calendar-oauth.md) | done |
| 05c | [Create Meet](./05-google-meet-calendar-api/05c-meet-create-on-event.md) | done |
| 05d | [Lifecycle](./05-google-meet-calendar-api/05d-meet-calendar-lifecycle.md) | done |

### 06 — Post-draw (done)

| # | Sub-plan | Status |
|---|----------|--------|
| 06 | [Epic](./06-post-draw-rsvp-wishlist-notifications/README.md) | done |
| 06a | [Wishlist email](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) | done |
| 06b | [RSVP alerts](./06-post-draw-rsvp-wishlist-notifications/06b-rsvp-decline-alerts.md) | done |
| 06c | [Redraw UI](./06-post-draw-rsvp-wishlist-notifications/06c-draw-reassignment-ui.md) | done |

### 07 — Admin analytics (done)

| # | Sub-plan | Status |
|---|----------|--------|
| 07 | [Epic](./07-admin-analytics-dashboard/README.md) | done |
| 07a | [Foundation](./07-admin-analytics-dashboard/07a-admin-foundation.md) | done |
| 07b | [Event log](./07-admin-analytics-dashboard/07b-platform-events-aggregates.md) | done |
| 07c | [Geography](./07-admin-analytics-dashboard/07c-admin-geography.md) | done |
| 07d | [Traffic](./07-admin-analytics-dashboard/07d-admin-traffic.md) | done |
| 07e | [Export/alerts](./07-admin-analytics-dashboard/07e-admin-ops-exports.md) | done |

### 08–12

| # | Plan | Status |
|---|------|--------|
| 08 | [Wishlist affiliates](./08-wishlist-affiliate-mvp.md) | waiting |
| 09 | [Flexible wishlist + cap](./09-wishlist-flexibility/README.md) | done |
| ↳ 09a | [Optional URL / physical store](./09-wishlist-flexibility/09a-optional-url-store-items.md) | done |
| ↳ 09b | [Per-gift cap](./09-wishlist-flexibility/09b-event-gift-budget-cap.md) | done |
| 10 | [Email template](./10-email-templates.md) | done _(manual staging smoke still pending)_ |
| 11 | [Account deletion](./11-account-deletion/README.md) | done |
| ↳ 11a | [Cascade policy + service](./11-account-deletion/11a-deletion-policy-and-service.md) | done |
| ↳ 11b | [My account UI](./11-account-deletion/11b-delete-account-ui.md) | done |
| 12 | [Stripe billing](./12-stripe-billing/README.md) | in progress |
| ↳ 12a | [Freemium entitlements](./12-stripe-billing/12a-freemium-entitlements.md) | in progress |
| ↳ 12b | [Event-creation paywall](./12-stripe-billing/12b-event-creation-paywall.md) | in progress _(UX limit; Stripe paywall pending)_ |
| ↳ 12c | [Checkout R$ 10 / event](./12-stripe-billing/12c-stripe-pay-per-event.md) | waiting |
| ↳ 12d | [Annual subscription R$ 100 + webhooks](./12-stripe-billing/12d-stripe-subscription.md) | waiting |
| ↳ 12e | [Plans on the landing](./12-stripe-billing/12e-landing-pricing.md) | waiting |
| ↳ 12f | [Coupons and gifts (admin)](./12-stripe-billing/12f-coupons-admin.md) | waiting |

### 99

| # | Plan | Status |
|---|------|--------|
| 99 | [Backlog](./99-backlog.md) · [Roadmap](./99-future-enhancements.md) | index |

## Suggested order (epics)

| # | Priority | Depends on |
|---|----------|------------|
| 06 | P2 | 01 _(done)_ |
| 10 | P2 | 01 _(code delivered)_ |
| 12 | P2 | 01, 03, 07, 11, deploy, ADR 0014 |
| 08 | P3 | 01, validation |
| 09 | P1 | 01 _(done)_ |

**Next product work:** 12 (Stripe) or 08 (affiliates)

**Operational (outside a plan):** Railway or Kamal deploy — [deploy-railway.md](../guidelines/deploy-railway.md) · [AGENTS.md](../../AGENTS.md#deploy)

## Status values

| Status | Meaning |
|--------|---------|
| **waiting** | Not started or blocked |
| **in progress** | Active implementation |
| **done** | Scope delivered |

Checkboxes: `[ ]` waiting · `[~]` in progress · `[x]` done
