# Sub-plan 07d — Admin: traffic and visits

**#:** 07d  
**Epic:** [07 — Admin & analytics](./README.md)  
**Status:** done  
**Priority:** P0  
**Depends on:** [07b — Event log](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-traffic`

Ahoy server-side + country via CDN — Phase 3.

---

## Tasks

- [x] Ahoy gem + `visits` / `ahoy_events` migrations
- [x] Country via `CF-IPCountry`; IP removed before persisting the visit
- [x] `/admin/traffic` — top paths, hourly distribution
- [ ] Document Ahoy cookie/session in the privacy policy _(operational, pre-prod)_

**Acceptance:** main-route funnels without exposing PII.
