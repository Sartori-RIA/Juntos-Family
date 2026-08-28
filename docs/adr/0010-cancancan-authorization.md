# ADR 0010 — Authorization with CanCanCan

## Status

accepted (planned — implementation after the immediate MVP)

## Context

The MVP uses ad hoc checks (`current_user.events`) for the organizer and an **opaque token** (`invite_token`) for guests. That works for initial validation, but:

- There is no clear model of a **signed-in participant** (a user who received an invite and created an account).
- Permissions are scattered across controllers — risk of forgetting a check on a new action.
- Guests must not see third-party data (emails, full list, other people's draws, event editing).

CanCanCan is already planned in [stack-preferences.md](../guidelines/stack-preferences.md).

## Decision

Adopt **CanCanCan** with a centralized `Ability` and three contexts:

1. **Organizer** — `User` who owns the `Event`
2. **Guest** — access via `invite_token` without a session
3. **Invitee** — `User` linked to a `Participant` (later phase)

Guests (guest/invitee) **never** receive `:manage` on `Event` nor read other participants.

## Consequences

### Positive

- Single, testable policy (`spec/models/ability_spec.rb`)
- Views can hide actions with `can?`
- Less IDOR when new routes are added

### Negative

- Initial curve for guest-without-user (pass `participant` to `Ability`)
- Incremental migration — keep specs green on every PR

## Alternatives considered

| Option | Reason for rejection |
|--------|----------------------|
| Pundit | Less convention-over-config; the team already referenced CanCanCan |
| Manual forever | Does not scale; easy to forget a check |
| Devise roles (rolify) | Overkill — only 2–3 roles |

## Implementation plan

See [plans/02-cancancan-authorization/README.md](../plans/02-cancancan-authorization/README.md).

## References

- [OWASP — Broken Access Control](https://owasp.org/Top10/A01_2021-Broken-Access-Control/)
- [CanCanCan](https://github.com/CanCanCommunity/cancancan)
