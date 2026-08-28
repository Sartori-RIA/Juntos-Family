# ADR 0013 — Admin dashboard and first-party analytics

**Status:** accepted  
**Date:** 2026-06-09  
**Authors:** Product / Engineering

## Context

During MVP validation we need to know whether real users are using the product (sign-ups, events, invites, draws) without depending on paid external tools. At the same time we must respect LGPD (Brazilian data-protection law): minimize PII, aggregate data in the admin UI, and restrict access.

## Decision

### Admin access

- Flag `users.admin` promoted **only via console/SQL** — never in sign-up strong params
- CanCanCan authorization: `can :manage, :admin_dashboard` if `user.admin?`
- `/admin` namespace separate from the event-organizer dashboard

### First-party collection (`platform_events`)

- Service `PlatformAnalytics.track(name, user:, request:, **properties)`
- No-op in tests by default (`config.x.platform_analytics_enabled_in_test`)
- Properties: domain IDs (event_id, participant_id) — **no** invite tokens, emails, or wishlist URLs
- `country_code` via `CF-IPCountry` header or user profile; `locale` via `I18n.locale`

### Daily aggregates (`daily_metrics`)

- Job `Admin::AggregateDailyMetricsJob` (00:05 UTC) idempotent per day
- Trends UI reads aggregates — avoids a full real-time scan

### Traffic (Ahoy)

- Gem `ahoy_matey` server-side; **IP not persisted** on the visit
- Country aggregated when available via CDN
- Page `/admin/traffic` — top paths and hourly distribution

### Export and alerts

- CSV of aggregated metrics + summarized totals — no tokens
- Optional alert `ADMIN_ALERT_EMAIL` if DAU falls below `ADMIN_DAU_DROP_THRESHOLD`

### Retention

- Raw events: review quarterly (ops backlog); daily aggregates kept for validation history

## Consequences

### Positive

- Immediate operational visibility after deploy
- Rails monolith aligned with [ADR 0005](0005-rails-monolith-architecture.md)
- Base for invite → RSVP → draw funnel

### Negative

- More tables and jobs to operate
- Ahoy requires a privacy-policy mention before production
- DAU via first-party events complements (does not replace) `last_seen_at`

## Acceptance criteria

- [x] Admin promoted via console can access `/admin`
- [x] Non-admin receives 403
- [x] MVP flow instrumentation recorded
- [x] Daily aggregator idempotent
- [x] CSV export without tokens
- [ ] Privacy policy updated before tracking in prod (operational)

## References

- [Plan 07](../plans/07-admin-analytics-dashboard/README.md)
- [ADR 0005 — Monolith](0005-rails-monolith-architecture.md)
