# Sub-plan 04c — Reactive linking flow on login

**#:** 04c  
**Epic:** [04 — Google linking](./README.md)  
**Status:** done  
**Priority:** P2  
**Depends on:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`

---

## Tasks

- [x] Copy: linking **does not** create a new account
- [x] “Forgot my password” link on the linking screen
- [x] `session[:google_oauth_link]` with expiration (~10 min)
- [x] Spec: expired session → alert + redirect to login

**Acceptance:** a user with an existing account understands the flow when clicking “Continue with Google” on login.
