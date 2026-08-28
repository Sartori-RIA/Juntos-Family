# Sub-plan 04b — Unlink Google account

**#:** 04b  
**Epic:** [04 — Google linking](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [04a — Link in My account](./04a-google-link-my-account.md)  
**Branch:** `feature/google-account-linking`

---

## Tasks

- [x] `UserGoogleIdentitiesController#destroy`
- [x] UI: secondary button + `data-turbo-confirm`
- [x] Specs: oauth_only blocked; with password removes identity

**Acceptance:** hybrid user unlinks Google and signs in with password only.
