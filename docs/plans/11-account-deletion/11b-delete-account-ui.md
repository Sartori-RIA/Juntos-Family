# Sub-plano 11b — UI e fluxo de exclusão de conta

**Nº:** 11b  
**Épico:** [11 — Exclusão de conta](./README.md)  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** [11a — Política e serviço](./11a-deletion-policy-and-service.md)  
**Branch:** `feature/account-deletion`

---

## Objetivo

Expor exclusão em **Minha conta** com confirmação forte, reautenticação quando aplicável, e feedback claro sobre o que será apagado.

---

## Fase 1 — Rotas e controller

- [x] `GET /account/delete` + `DELETE /account` (`AccountDeletionsController`)
- [x] `before_action :authenticate_user!`
- [x] `destroy` chama `Users::DeleteAccount.call` e `sign_out`
- [x] Rack::Attack — throttle `account_deletions/ip` (3/h)

---

## Fase 2 — Views e copy

- [x] `app/views/account_deletions/show.html.erb`
- [x] Partial `_danger_zone` em `devise/registrations/edit`
- [x] i18n pt-BR, en, es (`config/locales/account/`, `views/account_deletions/`)

---

## Fase 3 — Integração Devise

- [x] `RegistrationsController#destroy` redireciona para `delete_account_path`

---

## Fase 4 — Testes request

- [x] Senha correta / incorreta
- [x] OAuth-only + `EXCLUIR`
- [x] Admin bloqueado
- [x] Devise DELETE redireciona

---

## Referências

- `app/controllers/account_deletions_controller.rb`
- `app/views/devise/registrations/_danger_zone.html.erb`
- `spec/requests/account_deletions_spec.rb`
