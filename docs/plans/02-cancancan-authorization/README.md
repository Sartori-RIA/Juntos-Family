# Plan 02 — Authorization with CanCanCan

**#:** 02  
**File:** `02-cancancan-authorization/README.md`  
**Status:** done  
**Priority:** P1  
**Depends on:** [01 — Product MVP](../01-mvp-product.md)  
**Branch:** `feature/cancancan-authorization` _(Phases A–D on `main`; Phase E complete)_

Plan to replace manual checks (`current_user.events`) with **CanCanCan**, ensuring guests and participants see only what they should.

> **Progress:** Phases A–E delivered (Organizer + Guest + signed-in Invitee + hardening).  
> **Reference:** [ADR 0010](../../adr/0010-cancancan-authorization.md)

---

## Problem today

| Flow | Current auth | Risk |
|------|--------------|------|
| Organizer (`User`) | `current_user.events.find` | OK for event CRUD |
| Guest (`/invites/:token`) | Token only in the URL | OK for own RSVP/wishlist |
| Signed-in invited user | **Not modeled** | Can create events, does not see invites linked to the email |
| Post-draw | Token + assignment | Participant sees only the drawn person — OK |
| Future API / guessed URLs | No central policy | IDOR risk if routes grow |

Today guest security depends on **public token routes** and on the organizer using only `/events`. There is no explicit “signed-in participant” role.

---

## Roles (abilities)

```
┌─────────────┐     owns      ┌───────┐     has many    ┌─────────────┐
│   Guest     │── token ─────▶│ Event │◀── organizes ──│ Organizer   │
│ (no login)  │               │       │                 │ (User)      │
└─────────────┘               └───┬───┘                 └─────────────┘
                                  │
                            ┌─────▼─────┐
                            │Participant│
                            └───────────┘
                                  ▲
                                  │ email match (future)
                            ┌─────┴─────┐
                            │  Invitee  │
                            │ (User)    │
                            └───────────┘
```

| Role | Identification | Scope |
|------|----------------|-------|
| **Guest** | `invite_token` in params | Own RSVP, wishlist, assignment |
| **Invitee** | `User` + `Participant.user_id` or email | Same as guest + “my invites” dashboard |
| **Organizer** | `event.user_id == current_user.id` | Event CRUD, participants, draw, exclusions |

---

## Permission matrix

| Resource | Guest (token) | Invitee (User) | Organizer |
|----------|---------------|----------------|-----------|
| `Event` read (public details) | via invite | linked invites | own |
| `Event` create/update/destroy | — | — | ✓ |
| `Participant` CRUD | — | — | ✓ |
| `Participant` RSVP | own | own | — |
| `Wishlist` / `WishlistItem` | own | own | — |
| See drawn person's wishlist | if giver | if giver | — |
| `Draw` / draw | — | — | ✓ |
| `DrawExclusion` | — | — | ✓ |
| Participant list with emails | — | — | ✓ |
| See someone else's assignment | — | — | — |

**Golden rule:** a guest **never** sees the participant list, other people's emails, exclusions, or the organizer dashboard.

---

## Proposed implementation

### Phase A — Gem and base

```ruby
# Gemfile
gem "cancancan"

# app/models/ability.rb
class Ability
  include CanCan::Ability

  def initialize(user, participant: nil)
    @participant = participant # invite via token (Guest)

    if user.nil? && participant
      guest_abilities(participant)
    elsif user
      organizer_abilities(user)
      invitee_abilities(user)
    end
  end
end
```

```ruby
# ApplicationController
check_authorization unless: :devise_controller?
rescue_from CanCan::AccessDenied do
  redirect_to root_path, alert: t("errors.authorization.denied")
end
```

### Phase B — Controllers

| Controller | `authorize!` / `load_and_authorize_resource` |
|------------|---------------------------------------------|
| `EventsController` | `:manage` if `event.user == current_user` |
| `Events::ParticipantsController` | through `@event` |
| `Events::DrawsController` | `:create` on `@event` |
| `Events::DrawExclusionsController` | through `@event` |
| `InvitesController` | `authorize! :read, @participant` (token) |
| `InviteWishlistItemsController` | `authorize! :update, @participant.wishlist` |

Remove duplicated `current_user.events.find_by` — centralize in `Ability` + `accessible_by`.

### Phase C — Guest via token (no User)

`InvitesController` sets context:

```ruby
before_action :set_participant_from_token
authorize! :read, @participant, message: t("invites.not_found")
```

`Ability#guest_abilities`:

```ruby
can :read, Participant, id: participant.id
can :update, Participant, id: participant.id # RSVP
can :manage, Wishlist, participant_id: participant.id
can :read, Wishlist, id: receiver_wishlist_id # only after draw, via assignment
```

Assignment: custom action `:read_assignment` validating `draw.completed?` and `assignment.giver_id == participant.id`.

### Phase D — Signed-in invitee (growth loop)

- On login, `Participant.where(email: user.email, user_id: nil)` → optional `link_to_user!`
- Dashboard `/invites` (authenticated): events where they are a participant
- `can :read, Event, id: participant.event_id` **without** `:manage`
- Do not show organizer routes in the header if they have no own events

### Phase E — Views and defense in depth

Dedicated sub-plan: [02e — Hardening](./02e-authorization-hardening.md)

---

## Delivery order

1. **A + B** — Organizer (replace current checks) — lowest risk, highest gain
2. **C** — Formalize guest/token in Ability
3. **D** — Invitee dashboard (post MVP validation)
4. **E** — Ongoing hardening

Estimate: **A+B ≈ 1 PR**, **C ≈ 1 PR**, **D ≈ 1 PR**.

---

## Required tests

```ruby
# spec/models/ability_spec.rb
# spec/requests/authorization/events_spec.rb
# spec/requests/authorization/invites_spec.rb
```

Minimum scenarios:

- Organizer accesses their event ✓
- Another user on `/events/:id` ✗
- Valid token on the invite ✓
- Invalid token ✗
- Token A does not show B's assignment ✓
- Participant cannot access `POST /events/:id/draw` ✗

---

## Initial out of scope

- Admin / superuser
- Co-organizer
- Team permissions (company)
- OAuth / SSO roles

---

## References

- [CanCanCan wiki](https://github.com/CanCanCommunity/cancancan)
- [stack-preferences.md](../../guidelines/stack-preferences.md)
- [ADR 0010](../../adr/0010-cancancan-authorization.md)
