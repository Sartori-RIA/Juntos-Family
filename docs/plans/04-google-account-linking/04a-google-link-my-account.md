# Sub-plan 04a — Link Google in My account

**#:** 04a  
**Epic:** [04 — Google linking](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`

---

## Tasks

- [x] `Users::GoogleOauthLinkAccount` — result (`:success`, `:email_mismatch`, `:already_linked`, `:uid_taken`, `:failure`)
- [x] `OmniauthCallbacksController`: if `user_signed_in?` → link mode
- [x] **Connected accounts** section on `devise/registrations/edit`
- [x] i18n pt-BR, en, es
- [x] Specs: signed-in callback, mismatch, already linked

**Acceptance:** `maria@example.com` + password links Google of the same email; login by password or Google still works.
