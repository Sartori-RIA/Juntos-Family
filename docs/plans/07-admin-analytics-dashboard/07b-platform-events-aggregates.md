# Sub-plano 07b — Event log e agregados diários

**Nº:** 07b  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [07a — Fundação](./07a-admin-foundation.md)  
**Branch:** `feature/platform-analytics`

`platform_events` + `daily_metrics` + instrumentação (Fases 2a–2b).

---

## Tarefas

- [ ] Tabelas `platform_events`, `daily_metrics`
- [ ] `PlatformAnalytics.track(name, **context)` — no-op em test
- [ ] Instrumentar: registro, login, evento, convite, abertura convite, RSVP, sorteio, wishlist
- [ ] `Admin::AggregateDailyMetricsJob` (00:05 UTC, idempotente)
- [ ] Gráficos overview (Chartkick ou Stimulus)
- [ ] Specs: track cria evento; job idempotente

**Aceite:** dashboard lê agregados, não full scan em tempo real.
