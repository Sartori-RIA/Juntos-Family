# Plano 04 — Vinculação proativa de conta Google _(épico)_

**Nº:** 04  
**Arquivo:** `04-google-account-linking/README.md`  
**Status:** aguardando  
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
| Login social com e-mail existente | Fluxo reativo com senha (já entregue no 03) |
| Usuário só Google | Pode definir senha em `/users/edit` (entregue) |

`users.email` unique já impede duplicata no cadastro. Este épico fecha **gaps de UX** e edge cases OAuth.

---

## Decisões de produto

| Decisão | Escolha |
|---------|---------|
| E-mail Google ≠ e-mail da conta | Rejeitar |
| Desvincular Google | Só com senha definida |
| Merge de contas com e-mails diferentes | Fora de escopo → [BL-033](../99-backlog.md) |

Detalhes: [ADR 0011](../../adr/0011-google-oauth-sign-in.md)

---

## Sub-planos

| Nº | Entrega | Status | Branch |
|----|---------|--------|--------|
| [04a](./04a-google-link-my-account.md) | Vincular em Minha conta | aguardando | mesmo |
| [04b](./04b-google-unlink.md) | Desvincular Google | aguardando | mesmo |
| [04c](./04c-google-link-login-flow.md) | Polish fluxo no login | aguardando | mesmo |
| [04d](./04d-google-link-onboarding-copy.md) | Copy cadastro/login | aguardando | mesmo |

**Ordem sugerida:** 04a → 04b → 04c → 04d (04d pode paralelizar).

---

## Estado atual (do 03)

- `GoogleAccountLinksController` — vinculação reativa com senha
- `Users::GoogleOauthCallback` + `GoogleOauthLinker`
- `user_identities` com índices unique

---

## Definição de pronto (épico)

- [ ] Sub-planos 04a–04d completos
- [ ] Specs request + service verdes
- [ ] Status **completo** neste arquivo e no [README](../README.md)

---

## Referências

- `app/controllers/google_account_links_controller.rb`
- [03 — Landing Google](../03-landing-google-meet.md)
