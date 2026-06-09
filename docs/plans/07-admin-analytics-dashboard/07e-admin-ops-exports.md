# Sub-plano 07e — Admin: export e alertas ops

**Nº:** 07e  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [07b — Agregados](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-ops`

Export CSV, alertas DAU — Fase 4.

---

## Tarefas

- [x] Export CSV auditado (`Admin::MetricsCsvExporter` — métricas + totais, sem tokens)
- [x] Alerta e-mail se DAU cai X% (`Admin::DauDropAlertJob` + `ADMIN_ALERT_EMAIL`)
- [~] Blazer read-only para ops — **descartado** no MVP (CSV + `/admin` suficientes)

**Aceite:** export não inclui tokens de convite.
