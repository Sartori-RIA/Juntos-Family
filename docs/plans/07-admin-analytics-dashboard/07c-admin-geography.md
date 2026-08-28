# Sub-plan 07c — Admin: geography and locale

**#:** 07c  
**Epic:** [07 — Admin & analytics](./README.md)  
**Status:** done  
**Priority:** P0  
**Depends on:** [07b — Event log](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-geography`

Country and locale ranking (Phase 2c).

---

## Tasks

- [x] Collect `country_code` / locale on `platform_events` (+ `CF-IPCountry` header)
- [x] Screen `/admin/geography` — top 10 countries, locale breakdown
- [x] Optional country field on the profile (`users.country_code`, `preferred_locale`)
- [x] LGPD (Brazilian data-protection law): aggregates only in the chart UI

**Acceptance:** view of BR + i18n markets (pt-BR, en, es).
