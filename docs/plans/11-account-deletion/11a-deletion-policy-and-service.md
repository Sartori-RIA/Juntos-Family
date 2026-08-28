# Sub-plan 11a — Cascade policy and deletion service

**#:** 11a  
**Epic:** [11 — Account deletion](./README.md)  
**Status:** done  
**Priority:** P1  
**Depends on:** [05d — Meet lifecycle](../05-google-meet-calendar-api/05d-meet-calendar-lifecycle.md)  
**Branch:** `feature/account-deletion`

---

## Goal

Centralize deletion logic in a testable service, with an explicit cascade and cleanup of external integrations — without depending only on Active Record `dependent:`.

---

## Phase 1 — Service `Users::DeleteAccount`

- [x] Create `app/services/users/delete_account.rb`
- [x] Interface: `DeleteAccount.call(user:)` → `Result` (success / error with `error_key`)
- [x] Single Active Record transaction
- [x] Order: block admin → `GoogleCalendar::Sync.before_destroy!` per event → anonymize analytics → `user.destroy!`

**Acceptance:** `DeleteAccount.call` removes a non-admin user and leaves `platform_events` without `user_id`.

---

## Phase 2 — Model adjustments

- [x] Comment on `User` — production destroy via the service
- [x] Existing `dependent:` sufficient; no migration

---

## Phase 3 — Service tests

- [x] Spec: destroy removes events, nullifies others' participation, anonymizes `platform_events`
- [x] Spec: admin blocked
- [x] Spec: `GoogleCalendar::Sync.before_destroy!` called per event
- [x] Spec: Google API failure does not prevent local delete

---

## References

- `app/services/users/delete_account.rb`
- `app/models/user.rb`
- `spec/services/users/delete_account_spec.rb`
