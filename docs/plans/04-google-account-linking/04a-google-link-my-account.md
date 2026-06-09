# Sub-plano 04a — Vincular Google em Minha conta

**Nº:** 04a  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`

---

## Tarefas

- [x] `Users::GoogleOauthLinkAccount` — result (`:success`, `:email_mismatch`, `:already_linked`, `:uid_taken`, `:failure`)
- [x] `OmniauthCallbacksController`: se `user_signed_in?` → link mode
- [x] Seção **Contas conectadas** em `devise/registrations/edit`
- [x] i18n pt-BR, en, es
- [x] Specs: callback logado, mismatch, já vinculado

**Aceite:** `maria@example.com` + senha vincula Google do mesmo e-mail; login por senha ou Google continua funcionando.
