# Sub-plan 07a — Admin: foundation and overview

**#:** 07a  
**Epic:** [07 — Admin & analytics](./README.md)  
**Status:** done  
**Priority:** P0  
**Depends on:** [01 — MVP](../01-mvp-product.md), validation deploy, **admin ADR**  
**Branch:** `feature/admin-foundation`

`admin` field, `/admin` namespace, direct SQL metrics (Phases 1a–1c).

---

## Tasks

- [x] Admin ADR ([0013](../../adr/0013-admin-analytics-policy.md))
- [x] Migration: `users.admin`, `last_seen_at`
- [x] `Ability`: `can :manage, :admin_dashboard` if `user.admin?`
- [x] **Admin only via `rails console`** — do not expose in strong params; promote with `User.where(email: "...").update_all(admin: true)`
- [x] `/admin` overview: totals + new 30d + organizer DAU/WAU/MAU
- [x] Product metrics: events, draws, participants, wishlists
- [x] Specs: non-admin 403; `admin: true` in params ignored

**Acceptance:** the team sees the overview in production with one admin promoted in the console.
