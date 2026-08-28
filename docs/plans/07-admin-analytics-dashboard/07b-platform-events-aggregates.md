# Sub-plan 07b — Event log and daily aggregates

**#:** 07b  
**Epic:** [07 — Admin & analytics](./README.md)  
**Status:** done  
**Priority:** P0  
**Depends on:** [07a — Foundation](./07a-admin-foundation.md)  
**Branch:** `feature/platform-analytics`

`platform_events` + `daily_metrics` + instrumentation (Phases 2a–2b).

---

## Tasks

- [x] Tables `platform_events`, `daily_metrics`
- [x] `PlatformAnalytics.track(name, **context)` — no-op in test
- [x] Instrument: sign-up, login, event, invite, invite open, RSVP, draw, wishlist
- [x] `Admin::AggregateDailyMetricsJob` (00:05 UTC, idempotent)
- [x] Overview charts (CSS bars from `daily_metrics`)
- [x] Specs: track creates event; job idempotent

**Acceptance:** dashboard reads aggregates, not a real-time full scan.
