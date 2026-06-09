# Sub-plano 05a — ADR 0012 e modelo de tokens Calendar

**Nº:** 05a  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [04 — Vinculação Google](../04-google-account-linking/README.md)  
**Branch:** `feature/google-meet-calendar`

Decisões de segurança **antes** de persistir refresh tokens.

---

## Tarefas

- [x] Redigir `docs/adr/0012-google-calendar-oauth-tokens.md`
- [x] Migration: tokens criptografados + `events.google_calendar_event_id`, `events.meet_auto_created`
- [x] Atualizar `docs/adr/README.md` e `docs/README.md`

**Aceite:** ADR aceito; schema definido; nenhum token em texto claro.

---

## Decisões (rascunho ADR)

- Armazenamento: `google_calendar_credentials`
- Criptografia: `ActiveRecord::Encryption`
- Escopo: `calendar.events`
- Revogação ao desvincular Google ou revogar Calendar
