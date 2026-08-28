# Plan 10 — Transactional email template

**#:** 10  
**File:** `10-email-templates.md`  
**Status:** done (code delivered — optional manual smoke in staging/MailCatcher)  
**Priority:** P2  
**Depends on:** [01 — Product MVP](./01-mvp-product.md) (existing mailers)  
**Branch:** `feature/email-templates`  
**Backlog:** [BL-054](./99-backlog.md)

---

## Goal

Replace “raw” emails (minimal HTML, loose text) with a consistent **brand layout** — logo, typography, CTA button, footer — across all transactional emails (invites, draw, reminders, Devise, admin).

Improves product perception and click-through on invite/draw links.

---

## Current state

| Area | Today |
|------|-------|
| Layout | `app/views/layouts/mailer.html.erb` — empty `<body>`, no style |
| `ParticipantMailer` | Basic HTML (`<h1>`, `<p>`, link); parallel `.text.erb` version |
| `AdminMailer` | Simple HTML + text |
| Devise mailers | Default templates with English in part of the copy |
| CSS | “inline needed” comment; **no** `premailer` / shared partials |
| Preview | No registered `ActionMailer::Preview` |

Active mailers: `ParticipantMailer` (invitation, draw_notification, rsvp_reminder, event_reminder), `AdminMailer` (dau_drop_alert), Devise (reset password, etc.).

---

## Product decisions (close before coding)

| Decision | Choice |
|----------|--------|
| Format | **Multipart** — always `text/html` + `text/plain` (accessibility + clients without HTML) |
| Style | Single Juntos layout — colors aligned with the app (UI stone/teal), logo at the top |
| CSS | Styles in the layout + **`premailer-rails`** for automatic inlining (Gmail/Outlook compatibility) |
| CTA | Partial `_button.html.erb` — solid button, fallback link in the text |
| Footer | App name, site link, contextual “you received this because…” per mailer |
| i18n | Copy via `config/locales/mailers/` (pt-BR, en, es) — align Devise with `devise-i18n` |
| Dark mode | Out of v1 scope — fixed light background |
| Images | Logo as a hosted **absolute URL** (asset pipeline / CDN); avoid heavy inline attachments |

---

## Out of scope

- Visual template editor in admin
- Marketing / newsletter emails
- Templates for plan [06a](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) (new mailers already enter this layout)
- Per-organizer customization (event color, etc.)

---

## Phase 1 — Layout foundation

- [x] Add gem `premailer-rails` (and lock in `Gemfile.lock`)
- [x] Refactor `layouts/mailer.html.erb` — table-based structure (600px), header with logo, content area, footer
- [x] Create partials in `app/views/mailers/shared/`:
  - `_header.html.erb`
  - `_footer.html.erb`
  - `_button.html.erb` (label + url)
- [x] `layouts/mailer.text.erb` — yield + textual footer
- [x] Helper `MailerHelper` (if needed): `mailer_logo_url`, `mailer_primary_color`

**Acceptance:** smoke-test mailer renders valid HTML with CTA and logo; premailer inlining applied.

---

## Phase 2 — ParticipantMailer

Migrate existing views to use partials; keep the same i18n keys (`participant_mailer.*`).

- [x] `invitation` — html + text
- [x] `draw_notification` — html + text
- [x] `rsvp_reminder` — html + text
- [x] `event_reminder` — html + text
- [x] Review subjects and preview text (first line of the text)

**Acceptance:** the four emails show the brand layout; invite/draw links as a button in HTML and a URL in the text.

---

## Phase 3 — Devise mailers

- [x] Style `app/views/devise/mailer/*` with the same layout (via `config.parent_mailer = ApplicationMailer`)
- [x] Ensure copy in pt-BR/en/es via existing locales (`devise-i18n`)
- [x] Reset password and email changed with a highlighted CTA

**Acceptance:** “forgot my password” flow sends email with the Juntos template.

---

## Phase 4 — AdminMailer

- [x] `dau_drop_alert` — html + text in the shared layout

**Acceptance:** operational alert readable on mobile and desktop.

---

## Phase 4b — Welcome (onboarding)

- [x] `UserMailer#welcome` — html + text in the shared layout
- [x] `SendWelcomeEmailJob` — email/password sign-up + first Google login
- [x] Preview, i18n pt-BR/en/es, specs

**Acceptance:** new user receives email with CTA “Create my first event”; Google login of an existing account does not fire.

---

## Phase 5 — Previews and tests

- [x] `spec/mailers/previews/` — preview of each mailer (dev: `/rails/mailers`)
- [x] Update existing mailer specs (HTML body assertions with key fragments, not a fragile snapshot)
- [ ] Verify delivery with MailCatcher (`MAILCATCHER=1`) and Resend in staging

**Acceptance:** previews accessible; suite green; visual smoke in MailCatcher documented in the PR.

---

## Manual steps

- [x] `bundle install` (premailer-rails)
- [ ] Check `MAIL_FROM` and logo URL in production (Railway env)
- [ ] Send a real email in staging before merge

---

## Definition of done

- [x] All transactional mailers use the shared layout
- [x] Multipart html+text in ParticipantMailer and AdminMailer
- [x] Previews registered
- [x] i18n pt-BR, en, es for new partials/footer (`config/locales/mailers/shared/`)
- [x] [README.md](./README.md) and [BL-054](./99-backlog.md) updated

---

## References

- `app/mailers/application_mailer.rb`
- `app/views/layouts/mailer.html.erb`
- `app/mailers/participant_mailer.rb`
- [06a — Wishlist email](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) — consume this layout when implementing
- [deploy-railway.md](../guidelines/deploy-railway.md) — `RESEND_API_KEY`, `MAIL_FROM`
