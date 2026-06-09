# Sub-plano 07b — Event log e agregados diários

**Nº:** 07b  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [07a — Fundação](./07a-admin-foundation.md)  
**Branch:** `feature/platform-analytics`

`platform_events` + `daily_metrics` + instrumentação (Fases 2a–2b).

---

## Tarefas

- [x] Tabelas `platform_events`, `daily_metrics`
- [x] `PlatformAnalytics.track(name, **context)` — no-op em test
- [x] Instrumentar: registro, login, evento, convite, abertura convite, RSVP, sorteio, wishlist
- [x] `Admin::AggregateDailyMetricsJob` (00:05 UTC, idempotente)
- [x] Gráficos overview (barras CSS a partir de `daily_metrics`)
- [x] Specs: track cria evento; job idempotente

**Aceite:** dashboard lê agregados, não full scan em tempo real.
