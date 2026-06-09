# Plano 04 — Vinculação proativa de conta Google _(épico)_

**Nº:** 04  
**Arquivo:** `04-google-account-linking/README.md`  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`  
**Backlog:** [BL-002](../99-backlog.md), [BL-003](../99-backlog.md)

Um único `User` por pessoa — e-mail/senha e Google no mesmo cadastro.

> **Pré-requisito para:** [05 — Meet Calendar API](../05-google-meet-calendar-api/README.md)

---

## Objetivo

| Persona | Resultado |
|---------|-----------|
| Usuário com senha | Vincula Google em **Minha conta** |
| Login social com e-mail existente | Fluxo reativo com senha |
| Usuário só Google | Pode definir senha e desvincular Google (com senha) |

---

## Sub-planos

| Nº | Entrega | Status |
|----|---------|--------|
| [04a](./04a-google-link-my-account.md) | Vincular em Minha conta | completo |
| [04b](./04b-google-unlink.md) | Desvincular Google | completo |
| [04c](./04c-google-link-login-flow.md) | Polish fluxo no login | completo |
| [04d](./04d-google-link-onboarding-copy.md) | Copy cadastro/login | completo |

---

## Definição de pronto (épico)

- [x] Sub-planos 04a–04d completos
- [x] Specs request + service verdes
- [x] Status **completo** neste arquivo e no [README](../README.md)

---

## Referências

- [ADR 0011](../../adr/0011-google-oauth-sign-in.md)
- `app/services/users/google_oauth_link_account.rb`
