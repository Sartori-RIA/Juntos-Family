# Sub-plan 11b — Account deletion UI and flow

**#:** 11b  
**Epic:** [11 — Account deletion](./README.md)  
**Status:** done  
**Priority:** P1  
**Depends on:** [11a — Policy and service](./11a-deletion-policy-and-service.md)  
**Branch:** `feature/account-deletion`

---

## Goal

Expose deletion in **My account** with strong confirmation, reauthentication when applicable, and clear feedback on what will be deleted.

---

## Phase 1 — Routes and controller

- [x] `GET /account/delete` + `DELETE /account` (`AccountDeletionsController`)
- [x] `before_action :authenticate_user!`
- [x] `destroy` calls `Users::DeleteAccount.call` and `sign_out`
- [x] Rack::Attack — throttle `account_deletions/ip` (3/h)

---

## Phase 2 — Views and copy

- [x] `app/views/account_deletions/show.html.erb`
- [x] Partial `_danger_zone` on `devise/registrations/edit`
- [x] i18n pt-BR, en, es (`config/locales/account/`, `views/account_deletions/`)

---

## Phase 3 — Devise integration

- [x] `RegistrationsController#destroy` redirects to `delete_account_path`

---

## Phase 4 — Request tests

- [x] Correct / incorrect password
- [x] OAuth-only + `EXCLUIR`
- [x] Admin blocked
- [x] Devise DELETE redirects

---

## References

- `app/controllers/account_deletions_controller.rb`
- `app/views/devise/registrations/_danger_zone.html.erb`
- `spec/requests/account_deletions_spec.rb`
