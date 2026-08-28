# Sub-plan 02e — Authorization hardening (Phase E)

**#:** 02e  
**Epic:** [02 — CanCanCan](./README.md)  
**Status:** done  
**Priority:** P1  
**Depends on:** Phases A–D of [02](./README.md) _(on `main`)_  
**Branch:** `feature/cancancan-authorization` _(ongoing)_

Defense in depth: views, IDOR specs, review on every PR.

---

## Tasks

- [x] `can?` / `cannot?` in event and invite views
- [x] Specs: guest A cannot access token B (wishlist IDOR)
- [x] Specs: user B cannot edit user A's event
- [x] IDOR checklist on PRs that touch controllers — [`authorization-idor-checklist.md`](../../guidelines/authorization-idor-checklist.md)
- [x] Brakeman with no new alerts on authorization routes (pre-existing warning in `ApplicationController`)

**Acceptance:** no action button without permission; request coverage on critical flows.
