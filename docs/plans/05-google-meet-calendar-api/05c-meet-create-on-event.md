# Sub-plano 05c — Criar Meet ao salvar evento

**Nº:** 05c  
**Épico:** [05 — Meet Calendar API](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [05b — OAuth Calendar](./05b-calendar-oauth.md)  
**Branch:** `feature/google-meet-calendar`

`GoogleCalendar::CreateEventWithMeet` **somente** quando organizador optar via toggle.

---

## Decisão de produto (2026-06-08)

Evento remoto **não** implica Meet automático. O organizador decide explicitamente:

| Campo / UI | Comportamento |
|------------|---------------|
| `remote` | “Evento remoto / encontro online” — independente do Meet |
| `create_google_meet` (boolean, default `false`) | Toggle “Usar Google Meet” — visível se remoto **e** Calendar autorizado |
| `meeting_url` | Manual (3a) quando toggle off, API falhou, ou sem Google vinculado |

**Default do toggle:** desligado — evita criar salas no Google sem intenção.

---

## Tarefas

- [ ] Migration: `events.create_google_meet` boolean, default `false`, null: false
- [ ] Gem ou HTTP client Calendar v3
- [ ] `app/services/google_calendar/` — `client`, `token_refresher`, `create_event_with_meet`
- [ ] Toggle “Usar Google Meet” no form (só se `remote` + Calendar OK); hint quando desligado: colar link manual ou deixar em branco
- [ ] Job `CreateMeetLinkJob` (Solid Queue) se API lenta — dispara só com toggle on
- [ ] Falha API → flash warning; save do evento não bloqueia; fallback manual
- [ ] Specs WebMock/VCR: remoto sem toggle não chama Calendar; toggle on gera Meet

**Aceite:** com toggle ligado, `meeting_url` válido `meet.google.com` sem input manual; com toggle desligado, nenhuma chamada à Calendar API.

**Privacidade:** não convidar participantes Juntos ao evento Calendar.
