# Plan 03 — Landing page, Google Sign-In, and Google Meet

**#:** 03  
**File:** `03-landing-google-meet.md`  
**Status:** done  
**Priority:** P2  
**Depends on:** [01 — Product MVP](./01-mvp-product.md)  
**Branch:** `feature/landing-google-meet` _(merge pending)_  
**Continues in:** [04 — Google linking](./04-google-account-linking/README.md) · [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md)

Expansion of acquisition (public marketing), social login, and support for remote events with video conferencing.

> **Related:** [juntos-project-overview.md](../context/juntos-project-overview.md), [ux-principles.md](../guidelines/ux-principles.md), [ADR 0009](../adr/0009-devise-argon2-authentication.md), [ADR 0011](../adr/0011-google-oauth-sign-in.md)  
> **ADRs:** [0011](../adr/0011-google-oauth-sign-in.md) (OAuth) — automatic Calendar/Meet requires a future ADR (Phase 3b)

---

## Goal

| Initiative | Why |
|------------|-----|
| **Landing page** | Explain value, convert visitors into sign-ups, SEO and organic sharing |
| **Google Sign-In** | Reduce onboarding friction (family audience + remote teams) |
| **Google Meet** | Distant families and groups hold the event in the same virtual “place” |

Aligned with the positioning: *“Together, even when apart.”* and the secondary audience (international families, remote teams).

---

## Current state (delivered)

| Area | Implementation |
|------|----------------|
| Home page | `LandingController` — marketing landing; signed in → `events_path` |
| Authentication | Devise + Argon2 + **Google OAuth** (`user_identities`) |
| Remote event | `remote` + manual `meeting_url` (Meet, Zoom, Teams) |
| i18n | Landing, Devise, events — pt-BR, en, es |

---

## Previous state (MVP — superseded)

| Area | Before | Gap (resolved) |
|------|--------|----------------|
| Home page | `HomeController#show` — simple hero | Full landing with SEO |
| Authentication | Email/password only | Google Sign-In + linking |
| Remote event | Date + description only | Video-conference link |

---

## Phase overview

```
Phase 1 ─ Public landing page (marketing + conversion)
Phase 2 ─ Google Sign-In (Devise + OmniAuth)
Phase 3a ─ Meet: manual field + display on event/invite
Phase 3b ─ Meet: creation via Calendar API **only if the organizer turns on the toggle** (opt-in)
```

Suggested order: **1 → 2 → 3a → 3b**. Manual Meet delivers value quickly; the API requires extra scopes and consent.

---

## Phase 1 — Landing page

**Phase status:** done

### Goal

A public page that **sells** Juntos before login — different from the organizer dashboard.

### Proposed routing

| Route | Behavior |
|-------|----------|
| `GET /` | Visitor → marketing landing; signed in → redirect `events_path` |
| `GET /events` | Authenticated dashboard (unchanged) |

Future alternative: `www` vs `app` subdomain — **out of initial scope** (monolith, [ADR 0005](../adr/0005-rails-monolith-architecture.md)).

### Page sections (mobile-first)

1. **Hero** — emotional headline, subcopy, primary CTA “Create a free event”, secondary “How it works”
2. **Problem → solution** — chaotic WhatsApp vs invites, RSVP, wishlist, draw in one place
3. **How it works** — 3–4 illustrated steps (create → invite → wishlist → draw)
4. **Who it's for** — families at a distance, friends, Christmas, birthdays, remote teams
5. **Highlights** — mobile-first, free during validation, link invites, wishlist with any store
6. **Social proof** (when available) — testimonials, event counter (optional, aggregated data)
7. **FAQ** — is it free?, draw privacy, does a guest need an account?, languages
8. **Footer** — login, [terms](/terms), [privacy](/privacy), locale switcher

### UX / visual

- Follow [ux-principles.md](../guidelines/ux-principles.md): welcoming, calm, modern — **not** a “corporate SaaS” landing
- Current palette (amber + stone); hero with a subtle gradient (consistent with the 404 page)
- Images: real photos or light illustrations — avoid clip-art of “generic Secret Santa”
- **One** primary action per viewport in the hero

### SEO & sharing

- `content_for :title`, `meta_description`, Open Graph (`og:title`, `og:description`, `og:image`)
- Dedicated OG image (1200×630) — event/family, Juntos logo
- `hreflang` for pt-BR, en, es
- Heading hierarchy (single `h1` in the hero)
- Performance: lazy-load images; avoid heavy JS on the landing

### i18n

Files: `config/locales/views/landing/{pt-BR,en,es}.yml`

Reference copy (pt-BR):

- Headline: *“Celebrar juntos, mesmo longe.”*
- Sub: *“Convites, listas de desejos e amigo secreto — simples, bonito e no celular.”*

### Technical implementation

```
app/controllers/landing_controller.rb
app/views/landing/show.html.erb
app/views/layouts/landing.html.erb
app/helpers/landing_helper.rb
```

- [x] `landing` layout without signed-in app nav; header with logo + Sign in + sign-up
- [x] Sections: hero, problem/solution, how it works, audience, highlights, FAQ, CTA
- [x] Redirect `/` → `events_path` if signed in
- [x] SEO: title, meta description, Open Graph, hreflang (pt-BR, en, es)
- [x] Dedicated i18n in `config/locales/views/landing/`
- [x] Language selector in the footer (session via `?locale=`)
- [x] Dedicated OG image (`public/og-image.png`, 1024×537 — social sharing)
- [x] Specs: request (200, CTAs, signed-in redirect, locale); helper

### Metrics

- CTA click → sign-up (optional UTM: `?utm_source=landing`)
- Bounce / scroll rate (later phase — [07-admin-analytics-dashboard.md](07-admin-analytics-dashboard/README.md))

---

## Phase 2 — Google authentication

**Phase status:** done

### Goal

“Continue with Google” on sign-up and login, **keeping** email/password for those who prefer it.

### Proposed stack

| Piece | Choice |
|-------|--------|
| Gem | `omniauth-google-oauth2` |
| Devise | `:omniauthable` module on `User` |
| Accounts | `user_identities` table (provider, uid, email) **or** `provider`/`uid` columns on User |

Recommendation: **`user_identities`** — supports multiple providers in the future (Apple, Microsoft).

```ruby
# user_identities
#   user_id:references
#   provider:string   # "google_oauth2"
#   uid:string
#   email:string
#   index unique [provider, uid]
```

### Flows

| Scenario | Behavior |
|----------|----------|
| New Google email | Creates `User` (profile name) + `UserIdentity`; login |
| Email already exists (email/password sign-up) | “Link Google account?” screen — requires current password **or** one-time magic link |
| Google login, identity already linked | Direct login |
| Google-only account, no password | Allow; offer optional “set password” in settings |

### UI

- [x] “Continue with Google” button on `devise/sessions/new` and `devise/registrations/new`
- [x] Button on the landing (hero, CTA, header) and app header
- [x] Google style (SVG logo + text); touch ≥ 44px
- [x] Linking screen (`GoogleAccountLinksController`) with password
- [x] Google-only account: set password at `/users/edit` (My account)

### Configuration

```yaml
# ENV (never commit)
GOOGLE_OAUTH_CLIENT_ID=
GOOGLE_OAUTH_CLIENT_SECRET=
```

Google Cloud Console:

- OAuth consent screen (app name, logo, privacy policy URL when available)
- **Redirect URIs:** `http://localhost:3000/users/auth/google_oauth2/callback` (dev) + `https://APP_HOST/users/auth/google_oauth2/callback` (prod)
- **JavaScript origins:** `http://localhost:3000` + `https://APP_HOST`
- Phase 2 scopes: **`openid`, `email`, `profile`** only — **no** Calendar

### Security

- `OmniAuth.config.allowed_request_methods = [:post]` (CSRF)
- Validate Google `email_verified` before trusting the email
- Do not use Google email as the only factor to link a sensitive account without confirmation
- Log of new OAuth links (optional)

### LGPD (Brazilian data-protection law) / privacy

- Privacy policy mentioning Google OAuth and data received (name, email, avatar URL)
- Do not persist Google tokens beyond what is needed; refresh token only if Phase 3b requires Calendar

### Tests

- [x] OmniAuth test mode (`OmniAuth.config.test_mode`)
- [x] Request spec: callback creates user; callback links existing user; unverified email → friendly error
- [x] Service spec: `Users::GoogleOauthCallback`
- [x] Request spec: password linking flow (`GoogleAccountLinksController`)

---

## Phase 3 — Google Meet (remote events)

### Goal

The organizer marks the event as remote and participants access the video conference from the event and the invite.

### Phase 3a — Manual link (fast MVP+)

**Phase status:** done

**No** Calendar API — low risk, ship fast.

```ruby
# events
#   remote:boolean, default: false, null: false
#   meeting_url:string, null: true
```

- [x] `Events::MeetingUrlValidator` (Meet, Zoom, Teams)
- [x] Event form + badge/display on `events/show` and `invites/show`
- [x] “Join the video call” button
- [x] Invite and post-draw emails
- [x] Validator specs

| Rule | Detail |
|------|--------|
| `remote` true | Show meeting field; recommended to validate host `meet.google.com` (and optionally `zoom.us`, `teams.microsoft.com`) |
| Event UI | “Remote event” checkbox + URL input or “Paste Meet link” button |
| Display | `events/show`, `invites/show`, invite and post-draw emails |
| Guest | “Join the video call” button (`target="_blank"`, `rel="noopener noreferrer"`) |

Copy (pt-BR): *“Encontro online”* / *“Entrar no Google Meet”*

Validator: `Events::MeetingUrlValidator` — HTTPS, host allowlist, no javascript/data URLs (same spirit as [wishlist-url-security.md](../guidelines/wishlist-url-security.md)).

### Following plans (out of this scope)

| Phase | Plan | Summary |
|-------|------|---------|
| **2b** | [04 — Google linking](./04-google-account-linking/README.md) | Link/unlink in My account; reinforce the login flow |
| **3b** | [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md) | Meet via Calendar **with opt-in toggle**; ADR 0012; manual fallback (3a) |

Reactive linking flow on login (password on the link screen) **already delivered** in this plan (Phase 2a).

### Emails & invites

Include a Meet block when `meeting_url` is present:

- `ParticipantMailer#invitation`
- `ParticipantMailer#draw_notification`
- Future reminders ([06-post-draw-rsvp-wishlist-notifications.md](06-post-draw-rsvp-wishlist-notifications/README.md))

---

## Interactions between initiatives

```mermaid
flowchart LR
  LP[Landing page] -->|CTA| REG[Sign-up]
  REG --> EMAIL[Email/password]
  REG --> GOOGLE[Google OAuth]
  GOOGLE --> APP[Create event]
  EMAIL --> APP
  APP --> REMOTE{Remote?}
  REMOTE -->|Yes 3a| PASTE[Paste Meet link]
  REMOTE -->|Yes + toggle 3b| API[Calendar API creates Meet]
  PASTE --> INV[Invite / RSVP]
  API --> INV
```

---

## Delivery order

| Phase | Delivery | Effort | ADR |
|-------|----------|--------|-----|
| **1** | Landing layout + sections + SEO + i18n + signed-in redirect | M | Optional |
| **2a** | `user_identities` + OmniAuth Google + Devise buttons | M | Yes |
| **2b** | Proactive linking + unlink — [plan](04-google-account-linking/README.md) | M | — |
| **3a** | `remote` + `meeting_url` + UI + invites + validator | S–M | No |
| **3b** | Calendar API + create Meet — [plan](05-google-meet-calendar-api/README.md) | L | ADR 0012 |
| **3c** | Event ↔ Calendar sync (optional) | M | — |

**S** = small · **M** = medium · **L** = large

---

## Out of scope (explicitly)

- Native Zoom / Teams (pasted link only in 3a if the allowlist expands)
- Google Meet **without** the organizer's Google account (3a always available)
- Landing with blog/CMS — static i18n content is enough in v1
- Apple/Facebook login — separate backlog
- Meeting recording or transcription

---

## Required tests

- Landing: anonymous sees hero + FAQ; signed-in user on `/` → `events_path`
- Google OAuth: new user, existing user, unverified email
- Meet 3a: invalid URL rejected; invite shows Meet button
- Invite token **does not** expose other participants' data when opening Meet
- Meet 3b: see tests in [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md)

---

## References

- [Product overview](../context/juntos-project-overview.md) — remote/international audience
- [Devise + Argon2](../adr/0009-devise-argon2-authentication.md)
- [UX principles](../guidelines/ux-principles.md)
- [Google Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
- [Google OAuth brand guidelines](https://developers.google.com/identity/branding-guidelines)
