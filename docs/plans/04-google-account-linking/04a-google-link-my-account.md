# Sub-plano 04a — Vincular Google em Minha conta

**Nº:** 04a  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking` _(mesmo branch do épico 04)_

Vinculação **proativa**: usuário logado com senha conecta Google sem passar pela tela de login.

---

## Objetivo

Botão em `/users/edit` → OAuth → `UserIdentity` criada quando e-mail Google == `current_user.email`.

---

## Tarefas

- [ ] `Users::GoogleOauthLinkAccount` — result (`:success`, `:email_mismatch`, `:already_linked`, `:uid_taken`, `:failure`)
- [ ] `OmniauthCallbacksController`: se `user_signed_in?` → link mode (não `GoogleOauthCallback`)
- [ ] Seção **Contas conectadas** em `devise/registrations/edit`
- [ ] i18n pt-BR, en, es
- [ ] Specs: callback logado, mismatch, já vinculado

**Aceite:** `maria@example.com` + senha vincula Google do mesmo e-mail; login por senha ou Google continua funcionando.

---

## Referências

- `app/services/users/google_oauth_linker.rb`
- [ADR 0011](../../adr/0011-google-oauth-sign-in.md)
