# Sub-plano 05d — Ciclo de vida Meet no Calendar

**Nº:** 05d  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [05c — Criar Meet](./05c-meet-create-on-event.md)  
**Branch:** `feature/google-meet-calendar`

Update/delete Calendar + polish mailers.

---

## Tarefas

- [x] `GoogleCalendar::UpdateEvent` — mudança de `event_on`
- [x] `GoogleCalendar::DeleteEvent` — destroy / desmarcar remoto
- [x] UI: badge “Link criado pelo Google” vs manual
- [x] Mailers / convites: copy “sala criada automaticamente” (i18n)
- [x] Specs: update data, destroy, mailer com URL gerada

**Aceite:** sem eventos órfãos no Google; fallback manual intacto.
