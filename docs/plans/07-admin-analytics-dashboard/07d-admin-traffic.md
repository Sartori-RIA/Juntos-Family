# Sub-plano 07d — Admin: tráfego e visitas

**Nº:** 07d  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [07b — Event log](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-traffic`

Ahoy server-side + país via CDN — Fase 3.

---

## Tarefas

- [x] Gem Ahoy + migrações `visits` / `ahoy_events`
- [x] País via `CF-IPCountry`; IP removido antes de persistir visita
- [x] `/admin/traffic` — top paths, distribuição horária
- [ ] Documentar cookie/sessão Ahoy na política de privacidade _(operacional, pré-prod)_

**Aceite:** funis de rotas principais sem expor PII.
