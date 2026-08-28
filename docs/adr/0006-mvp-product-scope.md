# ADR 0006 — Product MVP scope

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product

## Context

Juntos evolved from a "Secret Santa generator" into a private social-event platform. The MVP must prove value in simplicity, mobile experience, and organic growth via invites — without overengineering.

## Decision

### In scope — MVP

#### Events

- Create event: title, optional description, date, optional cover

#### Participants

- Add participants
- Invite via shareable link
- Invite via email
- RSVP confirmation

#### Draw (Secret Santa)

- Automatic random draw
- Draw anonymity
- Restrictions: cannot draw yourself, couples excluded, custom exclusions

#### Wishlists

- **Personal wishlist per participant** (not a global event list)
- External links from **any store**, subject to security validation ([ADR 0008](0008-wishlist-open-url-policy.md))
- Optional price range

#### Communication

- Automated emails
- Reminders
- Basic notifications

#### UX

- Mobile-first
- Fast flow; create an event in a few minutes

### Out of scope — MVP

- Event photos, albums, messages, history/memories
- Event types beyond the base flow (birthdays etc. as future labels)
- Premium, themes, branding, multiple simultaneous events
- WhatsApp, Telegram, Discord, calendar integrations
- Active monetization (freemium, affiliates) — see [ADR 0007](0007-free-during-validation.md)
- Product preview cards on the wishlist
- Transforming URLs into affiliate links (post-validation)

### Domain model (reference)

```
Event
  has_many :participants
  has_one  :draw

Participant
  belongs_to :event
  has_one    :wishlist
  has_many   :draw_exclusions (custom)

Wishlist
  belongs_to :participant
  has_many   :wishlist_items

WishlistItem
  belongs_to :wishlist
  # url, price_min, price_max, notes
```

Wishlist visibility: accessible to participants of the **same event** (so the person who drew someone can see that person's wishes). Authorization details at implementation.

## Consequences

### Positive

- Sliced, quickly deliverable scope
- Wishlist resolved: personal per participant, contextualized in the event
- Clear primary metric: invites per event / organic growth

### Negative

- Seasonality (Nov/Dec) — mitigate later with recurring event types
- No revenue in the MVP — depends on validation first

## MVP exit criteria

- [ ] Organizer creates an event and invites participants in < 5 min
- [ ] Participants confirm RSVP via link or email
- [ ] Draw runs with restrictions respected
- [ ] Participant keeps a personal wishlist with links from various stores (validated URLs)
- [ ] Invite and reminder emails working
- [ ] Usable experience on mobile

## References

- [Context — Project Overview](../context/juntos-project-overview.md)
- [Plan — Product MVP](../plans/01-mvp-product.md)
- [ADR 0008 — Open URLs](0008-wishlist-open-url-policy.md)
