# Sub-plan 07e — Admin: export and ops alerts

**#:** 07e  
**Epic:** [07 — Admin & analytics](./README.md)  
**Status:** done  
**Priority:** P0  
**Depends on:** [07b — Aggregates](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-ops`

CSV export, DAU alerts — Phase 4.

---

## Tasks

- [x] Audited CSV export (`Admin::MetricsCsvExporter` — metrics + totals, no tokens)
- [x] Email alert if DAU drops X% (`Admin::DauDropAlertJob` + `ADMIN_ALERT_EMAIL`)
- [~] Read-only Blazer for ops — **discarded** in the MVP (CSV + `/admin` enough)

**Acceptance:** export does not include invite tokens.
