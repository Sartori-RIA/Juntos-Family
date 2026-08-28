# Plan 07 — Admin dashboard and analytics _(epic)_

**#:** 07  
**File:** `07-admin-analytics-dashboard/README.md`  
**Status:** done  
**Priority:** P0  
**Depends on:** [01 — MVP](../01-mvp-product.md), validation deploy  
**Branch:** `feature/admin-analytics`  
**Backlog:** [BL-013](../99-backlog.md)–[BL-014](../99-backlog.md)

Internal dashboard: users, actives, usage, geography, traffic. **Not** the event-organizer dashboard.

> **ADR:** [0013](../../adr/0013-admin-analytics-policy.md)

---

## Goal

Answer: how many sign-ups, who comes back (DAU/WAU/MAU), invite→RSVP→draw funnel, countries, routes.

---

## Principles

1. Rails monolith ([ADR 0005](../../adr/0005-rails-monolith-architecture.md))
2. First-party events before PostHog/Plausible
3. Daily aggregates in the UI — not a full scan
4. LGPD (Brazilian data-protection law): minimize PII; admin **only via console**

---

## Sub-plans

| # | Delivery | Effort | Status |
|---|----------|--------|--------|
| [07a](./07a-admin-foundation.md) | Admin + SQL overview | S | done |
| [07b](./07b-platform-events-aggregates.md) | Event log + charts | M | done |
| [07c](./07c-admin-geography.md) | Countries and locale | M | done |
| [07d](./07d-admin-traffic.md) | Ahoy + traffic | M–L | done |
| [07e](./07e-admin-ops-exports.md) | CSV + alerts | L | done |

**Order:** 07a → 07b → 07c → 07d → 07e

---

## Metrics (reference)

| Area | Examples |
|------|----------|
| Users | total, new, 7d activation |
| Actives | DAU/WAU/MAU organizers; guests via token |
| Product | events, invites, draws, wishlists |
| Geo | `country_code`, locale pt-BR/en/es |

Instrumentation: `PlatformAnalytics.track` — see [07b](./07b-platform-events-aggregates.md).

---

## Definition of done (epic)

- [x] 07a–07e delivered
- [ ] Privacy policy updated before tracking in prod _(operational)_
- [x] Optional Blazer discarded — CSV + dashboard cover validation

---

## References

- [Product metrics](../../context/juntos-project-overview.md)
- [02 — CanCanCan](../02-cancancan-authorization/README.md)
