# Sub-plano 06b — Alertas de desistência pós-sorteio

**Nº:** 06b  
**Épico:** [06 — Notificações pós-sorteio](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md)  
**Branch:** `feature/post-draw-rsvp-alerts`

Notificar organizador e par afetado quando RSVP → `declined` após sorteio.

---

## Regras

- Janela ≥ 7 dias para sugestões automáticas de resorteio (configurável via `POST_DRAW_REDRAW_SUGGESTION_DAYS`)
- Notificar: organizador, giver e receiver do desistente
- Badge `needs_organizer_action` no evento

---

## Tarefas

- [x] `Participants::RsvpChangeHandler` no update de RSVP
- [x] `NotifyOrganizerDeclineJob` + `NotifyAffectedPairsJob`
- [x] Badge no dashboard de eventos (`organizer_status` + `EventsHelper`)
- [x] Specs: decline pós-sorteio; &lt; 7 dias sem resorteio automático

**Aceite:** organizador sabe a tempo; sem refazer sorteio automaticamente.
