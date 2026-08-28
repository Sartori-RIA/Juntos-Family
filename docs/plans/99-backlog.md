# Backlog — Juntos Family

**#:** 99  
**File:** `99-backlog.md`  
**Type:** prioritized idea queue (not a single delivery plan)  
**Update:** when promoting an item → create/sub-plan and mark status here

Items **without** a dedicated sub-plan stay in this queue until they become an epic (`NN-`) or sub-plan (`NNx-`).

> Long-term themes: [99 — Thematic roadmap](./99-future-enhancements.md)  
> Plan index: [README.md](./README.md)

---

## How to read

| Field | Meaning |
|-------|---------|
| **ID** | `BL-###` — reference in issues/PRs |
| **Status** | `idea` · `validate` · `planned` · `in progress` · `delivered` · `discarded` |
| **Destination** | Sub-plan, epic, or stays in the backlog |

---

## In progress / next

| ID | Title | Status | Priority | Destination |
|----|-------|--------|----------|-------------|
| BL-057 | Stripe billing (landing plans · admin coupons · 3 free · R$ 10/event · R$ 100/year) | planned | P2 | [12](./12-stripe-billing/README.md) — PR #10 |
| BL-066 | Basic SEO (sitemap · robots · canonical · JSON-LD · noindex app) | in progress | P3 | Branch `feature/seo-basics` |
| BL-015 | Wishlist affiliates (monetization MVP) | idea | P3 | [08](./08-wishlist-affiliate-mvp.md) |

---

## Delivered (reference)

| ID | Title | Status | Destination |
|----|-------|--------|-------------|
| BL-001 | CanCanCan hardening (views + IDOR) | delivered | [02e](./02-cancancan-authorization/02e-authorization-hardening.md) |
| BL-002 | Link Google in My account | delivered | [04a](./04-google-account-linking/04a-google-link-my-account.md) |
| BL-003 | Unlink Google | delivered | [04b](./04-google-account-linking/04b-google-unlink.md) |
| BL-004 | ADR 0012 + Calendar tokens | delivered | [05a](./05-google-meet-calendar-api/05a-calendar-tokens-adr.md) |
| BL-005 | Calendar OAuth + automatic Meet | delivered | [05b](./05-google-meet-calendar-api/05b-calendar-oauth.md) → [05c](./05-google-meet-calendar-api/05c-meet-create-on-event.md) |
| BL-013 | Admin overview dashboard | delivered | [07a](./07-admin-analytics-dashboard/07a-admin-foundation.md) |
| BL-014 | Analytics event log + aggregates | delivered | [07b](./07-admin-analytics-dashboard/07b-platform-events-aggregates.md) |
| BL-052 | Wishlist: optional URL + physical store | delivered | [09a](./09-wishlist-flexibility/09a-optional-url-store-items.md) |
| BL-053 | Event: per-gift cap | delivered | [09b](./09-wishlist-flexibility/09b-event-gift-budget-cap.md) |
| BL-054 | Transactional email template | delivered | [10](./10-email-templates.md) _(optional staging smoke)_ |
| BL-055 | Account deletion (LGPD) | delivered | [11](./11-account-deletion/README.md) |
| BL-042 | Terms + privacy policy | delivered | `/terms` + `/privacy` |
| BL-010 | Post-draw wishlist-updated email | delivered | [06a](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) |
| BL-011 | Post-draw decline alerts | delivered | [06b](./06-post-draw-rsvp-wishlist-notifications/06b-rsvp-decline-alerts.md) |
| BL-012 | Redraw / pair-transfer UI | delivered | [06c](./06-post-draw-rsvp-wishlist-notifications/06c-draw-reassignment-ui.md) |
| BL-056 | Improve `validates` on forms | delivered | `Event`, `WishlistItem`, `Participant` — decimal/varchar limits |
| BL-058 | 3 active-event limit (pre-Stripe anti-abuse) | delivered | `Users::EventEntitlement` — base [12a](./12-stripe-billing/12a-freemium-entitlements.md) |
| BL-059 | Minimum PWA (manifest + icons + installability) | delivered | PR #11 — `/manifest`, SW registration, layouts |

---

## SEO & organic discovery

| ID | Title | Status | Priority | Notes |
|----|-------|--------|----------|-------|
| BL-067 | Google Search Console + sitemap submit | idea | P3 | Operational post-deploy — verify domain, monitor indexing |
| BL-068 | SEO content (landing pages / blog) | idea | P4 | Long-tail “amigo secreto”, wishlist — see [BL-040](#) |
| BL-069 | OG image 1200×630 + `WebSite` schema | idea | P4 | Ideal social preview; search by brand name |

---

## Wishlist & gifts

| ID | Title | Status | Priority | Notes |
|----|-------|--------|----------|-------|
| BL-020 | Product preview cards (OG/oEmbed) | idea | P3 | ADR: scraping vs API |
| BL-021 | Wishlist categories and priority | idea | P3 | Drag-and-drop |
| BL-022 | Gift suggestions by interests | idea | P4 | Ad-driven risk — ADR |
| BL-023 | Marketplace expansion (US/EU/BR+) | idea | P4 | One `LinkBuilder` per store |

---

## Platform & auth

| ID | Title | Status | Priority | Notes |
|----|-------|--------|----------|-------|
| BL-030 | Apple Sign-In | idea | P4 | After Google is stable |
| BL-031 | Microsoft Sign-In | idea | P4 | Remote teams |
| BL-032 | Event co-organizer | idea | P4 | Outside current CanCanCan |
| BL-033 | Manual account merge (different emails) | idea | P4 | Human support |

---

## Acquisition & content

| ID | Title | Status | Priority | Notes |
|----|-------|--------|----------|-------|
| BL-040 | Blog/CMS on the landing | idea | P4 | Static i18n is enough in v1 |
| BL-041 | Social proof (event counter) | idea | P3 | Aggregated data, LGPD (Brazilian data-protection law) |

---

## Monetization & premium

| ID | Title | Status | Priority | Destination / notes |
|----|-------|--------|----------|---------------------|
| BL-051 | Premium features (ADR 0002) | planned | P2 | [12](./12-stripe-billing/README.md) — freemium by event count |
| BL-050 | Affiliate revenue analytics | idea | P4 | [99 § Phase 6](./99-future-enhancements.md) |

---

## Promoting a backlog item

1. Validate with product (aligned with [philosophy](../guidelines/product-philosophy.md)?)
2. ADR if there is an architectural decision
3. Create epic `NN-` or sub-plan `NNx-` (copy [TEMPLATE.md](./TEMPLATE.md))
4. Update [README.md](./README.md) and the `BL-###` status here

---

## Priority legend

| Priority | Meaning |
|----------|---------|
| P1 | Blocks or protects production |
| P2 | Next post-MVP product cycle |
| P3 | Clear value, can wait for validation |
| P4 | Exploratory / long term |
