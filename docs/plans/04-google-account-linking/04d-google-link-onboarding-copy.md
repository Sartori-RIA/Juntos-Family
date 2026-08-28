# Sub-plan 04d — Prevention copy on sign-up/login

**#:** 04d  
**Epic:** [04 — Google linking](./README.md)  
**Status:** done  
**Priority:** P3  
**Depends on:** [04a](./04a-google-link-my-account.md)  
**Branch:** `feature/google-account-linking`

---

## Tasks

- [x] Note on `devise/registrations/new` and `devise/sessions/new` (when OAuth is enabled)
- [x] Info log on `:link_required` / link failures — no PII (only `user_id`, `error_key`)

**Acceptance:** copy guides “use the **same email**” between password and Google.
