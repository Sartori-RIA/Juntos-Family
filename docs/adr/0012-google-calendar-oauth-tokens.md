# ADR 0012 — Tokens OAuth Google Calendar (Meet automático)

## Status

Aceito

## Contexto

O [ADR 0011](0011-google-oauth-sign-in.md) limita o login Google a escopos `email` e `profile`, sem refresh tokens. O [plano 05](../plans/05-google-meet-calendar-api/README.md) exige Meet automático via Calendar API quando o organizador opta por um toggle no evento remoto.

Requisitos:

- OAuth incremental — Calendar só após Google vinculado e ação explícita em Minha conta
- Persistir refresh token com criptografia em repouso
- Revogar tokens ao desvincular Google ou revogar Calendar
- Não convidar participantes Juntos ao evento Calendar (apenas link Meet no app)
- Falha da API não bloqueia save do evento; fallback manual (plano 03)

## Decisão

1. **Tabela dedicada:** `google_calendar_credentials` (`user_id` único, `access_token`, `refresh_token`, `expires_at`)
2. **Criptografia:** `ActiveRecord::Encryption` em `access_token` e `refresh_token`
3. **Provider OmniAuth separado:** `google_calendar` com escopo `calendar.events`, `access_type: offline`, `prompt: consent`
4. **Pré-requisito:** `UserIdentity` Google existente; e-mail do callback deve coincidir
5. **Evento:** colunas `create_google_meet` (default `false`), `google_calendar_event_id`, `meet_auto_created`
6. **Opt-in Meet:** toggle no formulário; remoto sem Meet permanece válido
7. **Revogação:** destroy de `GoogleCalendarCredential` em revogação Calendar ou unlink Google
8. **Serviços:** `GoogleCalendar::*` com refresh automático via `google-apis-calendar_v3`

## Consequências

### Positivas

- Superfície de ataque menor que Calendar no login inicial
- Tokens isolados da tabela `user_identities`
- Meet automático só com intenção explícita do organizador

### Negativas

- Chaves de criptografia por ambiente (`ACTIVE_RECORD_ENCRYPTION_*`)
- Consent screen extra para Calendar
- Dependência de APIs Google habilitadas no Cloud Console

## Alternativas consideradas

| Alternativa | Motivo de rejeição |
|-------------|-------------------|
| Estender `user_identities` com tokens | Mistura identidade e escopos sensíveis |
| Meet sem Calendar (Meet API standalone) | Calendar API é o caminho suportado para `hangoutsMeet` |
| Meet automático em todo evento remoto | Decisão de produto 2026-06-08 — toggle default off |

## Referências

- [Plano 05 — Meet Calendar API](../plans/05-google-meet-calendar-api/README.md)
- [ADR 0011 — Login Google](0011-google-oauth-sign-in.md)
- [Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
