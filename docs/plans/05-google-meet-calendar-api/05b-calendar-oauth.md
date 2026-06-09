# Sub-plano 05b — Autorização OAuth Calendar

**Nº:** 05b  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [05a — Tokens + ADR](./05a-calendar-tokens-adr.md)  
**Branch:** `feature/google-meet-calendar`

OAuth incremental com `access_type: offline` e escopo Calendar.

---

## Tarefas

- [x] Provider OmniAuth `google_calendar` separado do login
- [x] `Users::GoogleCalendarAuthorizer` — persiste tokens no callback
- [x] UI Minha conta: autorizar / revogar Calendar
- [x] Specs: callback mock com `credentials`

**Aceite:** organizador autoriza Calendar uma vez; refresh automático.
