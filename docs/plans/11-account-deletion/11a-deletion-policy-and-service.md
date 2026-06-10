# Sub-plano 11a — Política de cascata e serviço de exclusão

**Nº:** 11a  
**Épico:** [11 — Exclusão de conta](./README.md)  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** [05d — Ciclo de vida Meet](../05-google-meet-calendar-api/05d-meet-calendar-lifecycle.md)  
**Branch:** `feature/account-deletion`

---

## Objetivo

Centralizar a lógica de exclusão em um serviço testável, com cascata explícita e limpeza de integrações externas — sem depender só dos `dependent:` do Active Record.

---

## Fase 1 — Serviço `Users::DeleteAccount`

- [x] Criar `app/services/users/delete_account.rb`
- [x] Interface: `DeleteAccount.call(user:)` → `Result` (success / error com `error_key`)
- [x] Transação Active Record única
- [x] Ordem: bloquear admin → `GoogleCalendar::Sync.before_destroy!` por evento → anonimizar analytics → `user.destroy!`

**Aceite:** `DeleteAccount.call` remove usuário não-admin e deixa `platform_events` sem `user_id`.

---

## Fase 2 — Ajustes de modelo

- [x] Comentário em `User` — destroy de produção via serviço
- [x] `dependent:` existente suficiente; sem migration

---

## Fase 3 — Testes de serviço

- [x] Spec: destroy remove eventos, nullifica participação alheia, anonimiza `platform_events`
- [x] Spec: admin bloqueado
- [x] Spec: `GoogleCalendar::Sync.before_destroy!` chamado por evento
- [x] Spec: falha na API Google não impede delete local

---

## Referências

- `app/services/users/delete_account.rb`
- `app/models/user.rb`
- `spec/services/users/delete_account_spec.rb`
