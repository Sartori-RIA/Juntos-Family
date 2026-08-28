# Plan 04 — Proactive Google account linking _(epic)_

**#:** 04  
**File:** `04-google-account-linking/README.md`  
**Status:** done  
**Priority:** P2  
**Depends on:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`  
**Backlog:** [BL-002](../99-backlog.md), [BL-003](../99-backlog.md)

One `User` per person — email/password and Google on the same account.

> **Prerequisite for:** [05 — Meet Calendar API](../05-google-meet-calendar-api/README.md)

---

## Goal

| Persona | Outcome |
|---------|---------|
| User with password | Links Google in **My account** |
| Social login with existing email | Reactive flow with password |
| Google-only user | Can set a password and unlink Google (with password) |

---

## Sub-plans

| # | Delivery | Status |
|---|----------|--------|
| [04a](./04a-google-link-my-account.md) | Link in My account | done |
| [04b](./04b-google-unlink.md) | Unlink Google | done |
| [04c](./04c-google-link-login-flow.md) | Polish login flow | done |
| [04d](./04d-google-link-onboarding-copy.md) | Sign-up/login copy | done |

---

## Definition of done (epic)

- [x] Sub-plans 04a–04d done
- [x] Request + service specs green
- [x] Status **done** in this file and in the [README](../README.md)

---

## References

- [ADR 0011](../../adr/0011-google-oauth-sign-in.md)
- `app/services/users/google_oauth_link_account.rb`
