# IDOR checklist — pull requests

Use on PRs that change controllers, routes, or authorization policies.

## Before merging

- [ ] Every mutable resource goes through `authorize!` or `load_and_authorize_resource`
- [ ] Query scope uses `accessible_by` or a user association (`current_user.events`, `@participant.wishlist.items`)
- [ ] Public token routes do not expose another participant's IDs (wishlist, RSVP, assignment)
- [ ] Views hide buttons with `can?` / `cannot?` in organizer and invite flows
- [ ] Request specs cover a signed-in intruder and a crossed token on the touched flows
- [ ] `bundle exec brakeman` with no new alerts on authorization routes

## Minimum scenarios (regression)

| Flow | Expected |
|------|----------|
| User B on A's `/events/:id` | redirect + denied |
| User B edits/destroys A's event | denied |
| Token A + B's wishlist item | 404 |
| Invalid token | redirect root |

Reference: [ADR 0010](../adr/0010-cancancan-authorization.md), [plan 02e](../plans/02-cancancan-authorization/02e-authorization-hardening.md).
