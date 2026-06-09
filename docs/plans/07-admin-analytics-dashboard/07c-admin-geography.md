# Sub-plano 07c — Admin: geografia e locale

**Nº:** 07c  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [07b — Event log](./07b-platform-events-aggregates.md)  
**Branch:** `feature/admin-geography`

Ranking países e locales (Fase 2c).

---

## Tarefas

- [x] Coleta `country_code` / locale em `platform_events` (+ header `CF-IPCountry`)
- [x] Tela `/admin/geography` — top 10 países, breakdown locale
- [x] Campo país opcional no perfil (`users.country_code`, `preferred_locale`)
- [x] LGPD: agregados apenas na UI de gráficos

**Aceite:** visão BR + mercados i18n (pt-BR, en, es).
