# Sub-plano 05c — Criar Meet ao salvar evento

**Nº:** 05c  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [05b — OAuth Calendar](./05b-calendar-oauth.md)  
**Branch:** `feature/google-meet-calendar`

`GoogleCalendar::CreateEventWithMeet` no create/update de evento remoto.

---

## Tarefas

- [ ] Gem ou HTTP client Calendar v3
- [ ] `app/services/google_calendar/` — `client`, `token_refresher`, `create_event_with_meet`
- [ ] Checkbox “Criar Google Meet automaticamente” no form (se Calendar OK)
- [ ] `CreateMeetLinkJob` (Solid Queue) se API lenta
- [ ] Falha API → flash warning; save do evento não bloqueia; fallback manual
- [ ] Specs WebMock/VCR

**Aceite:** `meeting_url` válido `meet.google.com` sem input manual.

**Privacidade:** não convidar participantes Juntos ao evento Calendar.
