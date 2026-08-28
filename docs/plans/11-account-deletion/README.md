# Plan 11 — Account deletion _(epic)_

**#:** 11  
**File:** `11-account-deletion/README.md`  
**Status:** done  
**Priority:** P1  
**Depends on:** [01 — Product MVP](../01-mvp-product.md), [04 — Google linking](../04-google-account-linking/README.md), [05 — Meet Calendar](../05-google-meet-calendar-api/README.md)  
**Branch:** `feature/account-deletion`  
**Backlog:** [BL-055](../99-backlog.md)

Allow the user to **permanently delete** the account in My account, with clear cascade rules (organized events, participations, Google integrations, analytics).

Aligned with LGPD (Brazilian data-protection law) — right to erasure. Complements [BL-042](../99-backlog.md) (terms/privacy).

---

## Delivered behavior

| Situation | Behavior |
|-----------|----------|
| Delete account | My account → Danger zone → `/account/delete` → `DELETE /account` |
| Cascade | `Users::DeleteAccount` — organized events, OAuth/Calendar, analytics anonymization |
| Google Calendar | `GoogleCalendar::Sync.before_destroy!` per event before destroy |
| Guest participations | `participants.user_id` → `null`; token invite remains |
| Admin | Blocked in the UI and in the service |

---

## Sub-plans

| # | Delivery | Priority | Status |
|---|----------|----------|--------|
| [11a](./11a-deletion-policy-and-service.md) | Cascade policy + `Users::DeleteAccount` | P1 | done |
| [11b](./11b-delete-account-ui.md) | My account UI + confirmation + specs | P1 | done |

**Suggested order:** 11a → 11b (UI depends on the service)

---

## Product decisions (epic)

| Decision | Choice |
|----------|--------|
| Deletion type | **Hard delete** — remove PII from `users` and linked data per policy |
| Organized events | **Delete all** (`has_many :events, dependent: :destroy`) — participants, draws, wishlists cascade |
| Participations (guest) | **Keep** the `Participant` record, `user_id` → `null` — token invite continues; organizer does not lose the event |
| Google Calendar / Meet | Before deleting each of the user's events, call `GoogleCalendar::Sync.before_destroy!` (same flow as the controller) |
| Google OAuth + Calendar tokens | Destroy with the user (`user_identities`, `google_calendar_credential`) |
| Analytics | **Anonymize** — `platform_events.user_id` and `ahoy_* .user_id` → `NULL`; keep aggregates without PII |
| Admin account | **Block** self-deletion in the UI; message to contact support |
| Confirmation | Current password (account with password) **or** type `EXCLUIR` + Turbo confirmation (oauth-only) |
| Post-deletion email | **Do not send** (address no longer exists); optional email *before* delete — out of v1 scope |
| Grace period | No soft-delete / grace period in v1 |
| Co-organizer | N/A — [BL-032](../99-backlog.md) out of scope |

---

## Out of scope (epic)

- Data export (LGPD portability) — future backlog
- Account deletion by support/admin in the dashboard
- Cancel deletion after confirming
- Notify organizers when a guest deletes their account (participation remains anonymous by email)

---

## Definition of done (epic)

- [x] 11a + 11b done
- [x] No orphan events on Google Calendar after organizer deletion
- [x] Service + request specs (happy path and blocks)
- [x] Rack::Attack on the deletion endpoint
- [x] Privacy copy in My account + `/privacy` page ([BL-042](../99-backlog.md))

---

## References

- `app/models/user.rb` — `dependent` associations
- `app/models/participant.rb` — `dependent: :nullify` on `User`
- `app/services/google_calendar/sync.rb` — `before_destroy!`
- `app/views/devise/registrations/edit.html.erb` — My account
- [04b — Unlink Google](../04-google-account-linking/04b-google-unlink.md) — OAuth confirmation pattern
