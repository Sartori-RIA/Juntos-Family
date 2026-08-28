# Sub-plan 12e — Plans section on the landing

**#:** 12e  
**Epic:** [12 — Stripe billing](./README.md)  
**Status:** waiting  
**Priority:** P2  
**Depends on:** [12a](./12a-freemium-entitlements.md) _(prices defined)_  
**Branch:** `feature/stripe-billing`

Show the three tiers on the public landing — transparency before sign-up, aligned with [03 — Landing](../03-landing-google-meet.md) and [monetization-ux.md](../../guidelines/monetization-ux.md).

---

## Goal

The visitor understands **free (3 events)**, **R$ 10/event**, and **R$ 100/year unlimited** without aggressive SaaS jargon; CTAs lead to sign-up (billing only after the limit or an explicit choice in My account).

---

## Placement on the page

Insert between highlights and FAQ (or after `steps` — validate in the PR):

```
hero → problem → steps → audiences → highlights → pricing → faq → cta
```

File: `app/views/landing/_pricing.html.erb` + `<%= render "landing/pricing" %>` in `show.html.erb`.

---

## Content (3 columns, mobile-first)

| Column | Copy highlights |
|--------|-----------------|
| **Free** | 3 events; draw, wishlist, invites; no card |
| **Per event** | R$ 10 one-off; pay only when you need the 4th+ |
| **Annual** | R$ 100/year; unlimited events; “ideal for anyone who organizes several times a year” |

- Optional badge on annual: “Best value” (10+ events/year)
- Short list of **what is the same** across the three (do not list nonexistent “premium” features)
- Tone: informative, no countdown/fake urgency

---

## CTAs

| Visitor state | Primary button per column |
|---------------|---------------------------|
| Anonymous | “Start free” → `new_user_registration_path` |
| Anonymous (annual/one-off) | “Create account” — explain that payment is after sign-up / at the limit |
| Signed in | Do not render the section on the landing (`/` redirects to events) — or “See my plan” link → My account |

**Note:** Stripe Checkout **not** on the anonymous landing in v1 — avoids an orphan session; the user signs up first.

---

## Visibility

- [ ] Section visible only when `BILLING_ENABLED=1` **or** `ENV["SHOW_PRICING_ON_LANDING"]=1` (allows preview during validation without charging)
- [ ] With billing off: section hidden or copy “Everything is free for now” — decide in ADR 0014

---

## i18n

- [ ] `config/locales/views/landing/{pt-BR,en,es}.yml` — keys `landing.pricing.*`
- [ ] Monetary values via helper (`number_to_currency`) with BRL locale

---

## SEO / accessibility

- [ ] Anchor `#planos` in the landing header/footer (“Plans and pricing”)
- [ ] Optional: `GET /pricing` → same partial or redirect `/#planos` (single canonical)
- [ ] Table/cards with semantic headings (`h2` section, `h3` per plan)

---

## Tests

- [ ] Request spec: landing includes the section when the flag is on
- [ ] Request spec: section absent when billing is off and no preview flag
- [ ] Helper spec: price formatting

**Acceptance:** mobile visitor sees three clear options; free CTA converts; pt-BR/en/es copy consistent with the paywall ([12b](./12b-event-creation-paywall.md)).
