# Sub-plano 05b — Autorização OAuth Calendar

**Nº:** 05b  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [05a — Tokens + ADR](./05a-calendar-tokens-adr.md)  
**Branch:** `feature/google-meet-calendar`

OAuth incremental com `access_type: offline` e escopo Calendar.

---

## Tarefas

- [ ] `session[:oauth_purpose]` — `:calendar` vs `:sign_in` / `:link`
- [ ] `Users::GoogleCalendarAuthorizer` — persiste tokens no callback
- [ ] UI Minha conta: autorizar / revogar Calendar
- [ ] Redirect do formulário de evento quando sem token
- [ ] Specs: callback mock com `credentials`

**Aceite:** organizador autoriza Calendar uma vez; refresh automático.
