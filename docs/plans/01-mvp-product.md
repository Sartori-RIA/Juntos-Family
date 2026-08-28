# Plan 01 — Product MVP (Juntos)

**#:** 01  
**File:** `01-mvp-product.md`  
**Status:** done  
**Priority:** P0  
**Depends on:** —  
**Branch:** _(closed — delivered on `main`)_

Implementation plan for the full MVP per [context/juntos-project-overview.md](../context/juntos-project-overview.md) and [ADR 0006](../adr/0006-mvp-product-scope.md).

> **Monetization:** free MVP — [ADR 0007](../adr/0007-free-during-validation.md).  
> **Deliveries:** each phase must be finished entirely before the next — [git-workflow.md](../guidelines/git-workflow.md).

## Goal

Launch a working version quickly to validate demand, sharing, UX, and organic growth.

## Success metrics

| Priority | Metric |
|----------|--------|
| Primary | Invites sent per event |
| Primary | Organic user growth |
| Secondary | Events created |
| Secondary | Draws completed |
| Secondary | Seasonal retention / returning users |

---

## Phase 1 — Foundation

### Infra & base app

- [x] Rails 8 app initialized
- [x] TailwindCSS configured
- [x] Mobile-first base layout (header, flash, minimal navigation)
- [x] Light authentication (email + password, session)
- [x] Active Storage for event cover
- [x] Mailer configured (SMTP via ENV or file in dev); Solid Queue in production

### Core models

- [x] `User`, `Event`, `Participant` — migrations, models, associations, fixtures, tests

---

## Phase 2 — Events

- [x] Event CRUD (organizer)
- [x] Lean form: title, description, date, cover
- [x] "My events" dashboard
- [x] Authorization policies (only the organizer edits)

---

## Phase 3 — Participants & invites

- [x] Add participant (name, email)
- [x] Shareable invite link (unique token)
- [x] Invite email (mailer + job)
- [x] RSVP flow (confirm / decline / maybe)
- [x] Participant list with status

**Growth loop:** each invite = a potential new user.

---

## Phase 4 — Draw (Secret Santa)

### Draw service

```
app/services/draw/
  assignment_generator.rb   # generates a valid permutation
  exclusion_rules.rb        # self, couples, custom
```

- [x] Model `Draw` + `DrawAssignment` (giver → receiver, encrypted or access-controlled)
- [x] Rules: cannot draw yourself
- [x] Rules: couples (mutually excluded pair of participant_ids)
- [x] Custom exclusions per participant
- [x] UI: organizer fires the draw when RSVPs are OK
- [x] UI: participant sees only their draw (anonymity)
- [x] Email notify after the draw

**Edge cases:** odd number of participants OK; impossible valid draw → clear error.

---

## Phase 5 — Wishlists

- [x] `Wishlist` belongs_to `Participant`
- [x] `WishlistItem`: url, price_min, price_max, notes
- [x] `Wishlists::UrlSafetyValidator` — any safe HTTPS store ([guideline](../guidelines/wishlist-url-security.md), [ADR 0008](../adr/0008-wishlist-open-url-policy.md))
- [x] UI: participant edits their list
- [x] UI: whoever drew X sees X's wishlist (after the draw, within the event)
- [x] Links with `rel="noopener noreferrer nofollow"`; no redirect proxy

**Planned rework ([09 — Flexible wishlist](09-wishlist-flexibility/README.md)):** optional URL (physical store) + per-gift cap on the event.

**Note:** URLs stored as originals — no affiliates in this phase. Affiliate only on ML/Shopee/Amazon BR later.

Affiliate plan (later phase): [08-wishlist-affiliate-mvp.md](08-wishlist-affiliate-mvp.md)

---

## Phase 6 — Communication

- [x] Mailers: invite, RSVP reminder, draw completed, event reminder
- [x] Scheduled jobs (Solid Queue / recurring.yml)
- [x] Basic in-app notifications (flash or simple badge)

---

## Phase 7 — Polish & launch

- [x] Mobile UX review on critical flows
- [x] Human empty states and error states
- [x] Minimum SEO / meta tags
- [x] Kamal deploy + production Postgres
- [x] Basic monitoring (health check, error reporting)

---

## Out of scope (MVP)

See [ADR 0006](../adr/0006-mvp-product-scope.md) and [99-future-enhancements.md](99-future-enhancements.md).

---

## Risks

| Risk | Mitigation |
|------|------------|
| Seasonality (Nov/Dec) | Post-MVP roadmap: birthdays, recurring events |
| Impossible draw | Algorithm with retry + message to the organizer |
| Invite spam | Email rate limit; opt-out |

---

## Suggested development sequence

```
Phase 1 → 2 → 3 → 5 (wishlist parallel to 4) → 4 → 6 → 7
```

Wishlist can be developed in parallel with the draw — weak dependencies until the "see the drawn person's wishlist" integration.

---

## References

- [Context — Overview](../context/juntos-project-overview.md)
- [ADR 0005 — Monolith](../adr/0005-rails-monolith-architecture.md)
- [ADR 0006 — Scope](../adr/0006-mvp-product-scope.md)
- [ADR 0007 — Free](../adr/0007-free-during-validation.md)
- [UX Principles](../guidelines/ux-principles.md)
