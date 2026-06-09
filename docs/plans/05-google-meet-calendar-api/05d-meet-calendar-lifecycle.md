# Sub-plano 05d — Ciclo de vida Meet no Calendar

**Nº:** 05d  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [05c — Criar Meet](./05c-meet-create-on-event.md)  
**Branch:** `feature/google-meet-calendar`

Update/delete Calendar + polish mailers.

---

## Tarefas

- [ ] `GoogleCalendar::UpdateEvent` — mudança de `event_on`
- [ ] `GoogleCalendar::DeleteEvent` — destroy / desmarcar remoto
- [ ] UI: badge “Link criado pelo Google” vs manual
- [ ] Mailers / convites: copy “sala criada automaticamente” (i18n)
- [ ] Specs: update data, destroy, mailer com URL gerada

**Aceite:** sem eventos órfãos no Google; fallback manual intacto.
