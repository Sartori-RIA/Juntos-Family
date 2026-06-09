# Plano 05 — Google Meet automático (Calendar API) _(épico)_

**Nº:** 05  
**Arquivo:** `05-google-meet-calendar-api/README.md`  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [03 — Meet manual](../03-landing-google-meet.md), [04 — Vinculação Google](../04-google-account-linking/README.md)  
**Branch:** `feature/google-meet-calendar`  
**Backlog:** [BL-004](../99-backlog.md)–[BL-005](../99-backlog.md)

Meet automático para eventos remotos; fallback manual (3a) permanece.

> **Console Google:** APIs Meet e Calendar habilitadas  
> **ADR:** [0012](../../adr/0012-google-calendar-oauth-tokens.md)

---

## Objetivo

Organizador com Google + Calendar autorizado marca evento remoto → app gera link Meet.

**Privacidade:** não convidar participantes Juntos ao Calendar — só link no convite.

---

## Decisões de produto

| Decisão | Escolha |
|---------|---------|
| Opt-in Meet | **Toggle** no formulário do evento — organizador escolhe se quer Meet; **default desligado** |
| Remoto ≠ Meet obrigatório | `remote: true` sem Meet é válido (presencial online com Zoom colado depois, ou sem link ainda) |
| Quem usa Meet automático | Organizador com identity Google + token Calendar **e** toggle ligado |
| Falha API | Warning + colar link manual (3a) |
| Participantes no Calendar | Não |
| Zoom/Teams automático | Fora de escopo |

---

## Sub-planos

| Nº | Entrega | Status |
|----|---------|--------|
| [05a](./05a-calendar-tokens-adr.md) | ADR 0012 + migrations tokens | completo |
| [05b](./05b-calendar-oauth.md) | OAuth incremental Calendar | completo |
| [05c](./05c-meet-create-on-event.md) | Criar Meet no save | completo |
| [05d](./05d-meet-calendar-lifecycle.md) | Update/delete + mailers | completo |

**Ordem:** 05a → 05b → 05c → 05d

---

## Estado atual (3a — completo)

- `events.remote` + `events.meeting_url` manual
- `Events::MeetingUrlValidator`, UI, mailers, convites

---

## Definição de pronto (épico)

- [x] ADR 0012 aceito
- [x] Sub-planos 05a–05d completos
- [x] Fallback manual intacto
- [x] Specs service + request + job verdes

---

## Referências

- [03 — Planos seguintes](../03-landing-google-meet.md#planos-seguintes-fora-deste-escopo)
- [Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
