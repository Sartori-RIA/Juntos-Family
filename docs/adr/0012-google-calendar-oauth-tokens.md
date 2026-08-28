# ADR 0012 — Google Calendar OAuth tokens (automatic Meet)

## Status

accepted

## Context

[ADR 0011](0011-google-oauth-sign-in.md) limits Google Sign-In to `email` and `profile` scopes, with no refresh tokens. [Plan 05](../plans/05-google-meet-calendar-api/README.md) requires automatic Meet via the Calendar API when the organizer opts in with a toggle on a remote event.

Requirements:

- Incremental OAuth — Calendar only after Google is linked and an explicit action in My account
- Persist the refresh token with encryption at rest
- Revoke tokens when unlinking Google or revoking Calendar
- Do not invite Juntos participants to the Calendar event (Meet link only in the app)
- API failure does not block event save; manual fallback (plan 03)

## Decision

1. **Dedicated table:** `google_calendar_credentials` (unique `user_id`, `access_token`, `refresh_token`, `expires_at`)
2. **Encryption:** `ActiveRecord::Encryption` on `access_token` and `refresh_token`
3. **Separate OmniAuth provider:** `google_calendar` with scope `calendar.events`, `access_type: offline`, `prompt: consent`
4. **Prerequisite:** existing Google `UserIdentity`; callback email must match
5. **Event:** columns `create_google_meet` (default `false`), `google_calendar_event_id`, `meet_auto_created`
6. **Meet opt-in:** toggle on the form; remote without Meet remains valid
7. **Revocation:** destroy `GoogleCalendarCredential` on Calendar revocation or Google unlink
8. **Services:** `GoogleCalendar::*` with automatic refresh via `google-apis-calendar_v3`

## Consequences

### Positive

- Smaller attack surface than Calendar on initial sign-in
- Tokens isolated from the `user_identities` table
- Automatic Meet only with explicit organizer intent

### Negative

- Encryption keys per environment (`ACTIVE_RECORD_ENCRYPTION_*`)
- Extra consent screen for Calendar
- Dependence on Google APIs enabled in Cloud Console

## Alternatives considered

| Alternative | Reason for rejection |
|-------------|----------------------|
| Extend `user_identities` with tokens | Mixes identity and sensitive scopes |
| Meet without Calendar (standalone Meet API) | Calendar API is the supported path for `hangoutsMeet` |
| Automatic Meet on every remote event | Product decision 2026-06-08 — toggle default off |

## References

- [Plan 05 — Meet Calendar API](../plans/05-google-meet-calendar-api/README.md)
- [ADR 0011 — Google Sign-In](0011-google-oauth-sign-in.md)
- [Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
