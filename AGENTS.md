# AGENTS.md — Juntos Family

Instructions for AI agents. **Documentation in English; code in English.** Product UI copy stays in I18n YAML (pt-BR, en, es).

## Stack (preferences)

| Area | Choice |
|------|---------|
| Passwords | **Devise + devise-argon2** |
| Tests | **RSpec** + Factory Bot, Shoulda, Fuubar (`spec/`) |
| Coverage | **SimpleCov** (min. 80% lines) |
| N+1 (dev) | **Bullet** |
| I18n | `config/locales/<domain>/<locale>.yml` (pt-BR, en, es) + `rails-i18n`, `devise-i18n` |
| Forms | **Simple Form** (`simple_form`) |
| Uploads | **Active Storage** |
| Authorization | **CanCanCan** — Organizer + Guest (token) + Invitee (signed-in) |
| Social login | **Google OAuth** — `omniauth-google-oauth2`, `user_identities` ([ADR 0011](docs/adr/0011-google-oauth-sign-in.md)) |
| Auto Meet | **Google Calendar API** — encrypted tokens, opt-in toggle ([ADR 0012](docs/adr/0012-google-calendar-oauth-tokens.md)) |
| Rate limit | **Rack::Attack** — login, invites, wishlist |
| Error monitoring | **Sentry** (`sentry-ruby`, `sentry-rails`) — production with `SENTRY_DSN` |

Details: [`docs/guidelines/stack-preferences.md`](docs/guidelines/stack-preferences.md)

## What Juntos is

A platform for private events and Secret Santa — social, mobile-first.

- Overview: [`docs/context/juntos-project-overview.md`](docs/context/juntos-project-overview.md)
- Index: [`docs/README.md`](docs/README.md)

## Conventions

- Docs EN / code EN — [`language-conventions.md`](docs/guidelines/language-conventions.md)
- Rails Guide + RuboCop + Brakeman + bundler-audit — [`ruby-rails-standards.md`](docs/guidelines/ruby-rails-standards.md)
- Git: short commits, complete phases — [`git-workflow.md`](docs/guidelines/git-workflow.md)
- I18n — [`i18n-structure.md`](docs/guidelines/i18n-structure.md)

## Before coding

1. [`docs/README.md`](docs/README.md)
2. ADRs **0005–0008**
3. Plans: [`docs/plans/README.md`](docs/plans/README.md) · backlog: [`99-backlog.md`](docs/plans/99-backlog.md) · next: [`12`](docs/plans/12-stripe-billing/README.md) · affiliates: [`08`](docs/plans/08-wishlist-affiliate-mvp.md)

## Commands

```bash
bundle exec rspec    # tests (SimpleCov → coverage/index.html)
bin/ci               # local pipeline
bin/dev              # server + tailwind (local)
bin/rails demo:seed  # demo accounts and events (development only)
```

Event cap: max **3 active** events per organizer (`Users::EventEntitlement`). In local dev, `EVENT_LIMIT_DISABLED=1` in `.env` lifts the cap.

### Docker (dev)

Full stack (Rails + **PostgreSQL** + MailCatcher) without a local Ruby install:

```bash
cp .env.example .env
docker compose up --build
# App: http://localhost:3000 — MailCatcher: http://localhost:1080 — Postgres: localhost:5432
```

One-off commands (migrate, console, rspec):

```bash
docker compose run --rm web bin/rails db:migrate
docker compose run --rm web bundle exec rspec
docker compose run --rm web bin/rails console
```

Volumes: code at `/rails`; gems in `bundle`; Postgres data in `postgres_data`.

Partial Postgres state (orphan seq after interrupted `schema:load`): `bin/docker-db-reset` or `docker compose down -v && docker compose up --build`.

Local without Docker still uses **SQLite** (`storage/*.sqlite3`).

### Email (dev — local or Docker)

```bash
docker compose up -d mailcatcher   # SMTP :1025, UI http://localhost:1080
cp .env.example .env             # MAILCATCHER=1 (Foreman loads via bin/dev)
bin/dev
```

Without MailCatcher, emails go to `tmp/mail/` (`:file` delivery).

With `MAILCATCHER=1`, jobs run **inline** (send on click). Restart `bin/dev` after changing `.env`.

### Google Sign-In (optional)

```bash
# .env — enables "Continue with Google" buttons
GOOGLE_OAUTH_CLIENT_ID=...
GOOGLE_OAUTH_CLIENT_SECRET=...
```

Redirect URI (dev): `http://localhost:3000/users/auth/google_oauth2/callback` — see [ADR 0011](docs/adr/0011-google-oauth-sign-in.md).

## Current phase

Free MVP — phases 1–7 **done**. Epics **02**–**07**, **09**–**11**, and **06** complete. Next: [12 — Stripe](docs/plans/12-stripe-billing/README.md), [08 — affiliates](docs/plans/08-wishlist-affiliate-mvp.md), or deploy.

Plans and status: [`docs/plans/README.md`](docs/plans/README.md)

## Deploy

### Railway (documented for MVP)

1. Create a web service + **Postgres** plugin on [Railway](https://railway.com)
2. Persistent volume: mount **`/rails/storage`**
3. Env: `RAILS_MASTER_KEY`, `DATABASE_URL` (automatic), `ACTIVE_RECORD_ENCRYPTION_*`, `SOLID_QUEUE_IN_PUMA=true`, `RESEND_API_KEY`, `MAIL_FROM`
4. Push the connected branch — health check `GET /up`

Full guide: [`docs/guidelines/deploy-railway.md`](docs/guidelines/deploy-railway.md)

### Kamal + Postgres (VPS)

1. Edit `config/deploy.yml` (host, registry, `APP_HOST`)
2. `.kamal/secrets`: `RAILS_MASTER_KEY`, `DB_PASSWORD`, `POSTGRES_PASSWORD` (same value), `SENTRY_DSN`, `GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`
3. `bin/kamal accessory boot db` → `bin/kamal setup`

Health check: `GET /up`. Production errors: **Sentry** (`SENTRY_DSN`) + logs via `Rails.error`.

## Domain model

```
User → Events → Participants → Wishlist (future)
```

## Wishlist security

[`docs/guidelines/wishlist-url-security.md`](docs/guidelines/wishlist-url-security.md)
