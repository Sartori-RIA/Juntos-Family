# Juntos Family

A Rails 8 app for private events and Secret Santa — mobile-first, built for families and groups who celebrate at a distance.

> *Together, even when apart.*

[![CI](https://github.com/Sartori-RIA/juntos-family/actions/workflows/ci.yml/badge.svg)](https://github.com/Sartori-RIA/juntos-family/actions/workflows/ci.yml)
[![Ruby](https://img.shields.io/badge/Ruby-4.0.1-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![Rails](https://img.shields.io/badge/Rails-8.1-red?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)
[![RSpec](https://img.shields.io/badge/RSpec-217%20examples-brightgreen)](spec/)
[![Coverage](https://img.shields.io/badge/coverage-95%25%20(lines)-brightgreen)](coverage/index.html)
[![i18n](https://img.shields.io/badge/i18n-pt--BR%20%7C%20en%20%7C%20es-blue)](#internationalization)

> **RSpec** and **coverage** badges are static — update them in this README when the suite changes. The **CI** badge reflects GitHub Actions.

Personal project by [Lucas Sartori](https://github.com/Sartori-RIA). Source is public for portfolio review; the production host is currently offline.

---

## What it does

Juntos replaces chaotic WhatsApp threads for celebrations:

- Events with invite links or email
- RSVP (yes / no / maybe)
- Wishlists with HTTPS links from any store
- Secret Santa draws with exclusions (couples, custom rules)
- Email notifications (invite, draw, reminders)

Full docs: [`docs/README.md`](docs/README.md) · Product overview: [`docs/context/juntos-project-overview.md`](docs/context/juntos-project-overview.md)

---

## Screenshots

From a local demo (`bin/rails demo:seed`), English UI.

<p align="center">
  <img src="docs/screenshots/01-landing.png" alt="Juntos landing page" width="800">
</p>

| Organizer event | Guest invite |
|-----------------|--------------|
| ![Organizer event with participants and RSVP status](docs/screenshots/02-event.png) | ![Guest invite with RSVP and wishlist](docs/screenshots/03-invite.png) |

<p align="center">
  <img src="docs/screenshots/04-draw.png" alt="Secret Santa match and receiver wishlist" width="560">
</p>

---

## Stack

| Area | Technology |
|------|------------|
| Backend | Rails 8.1 (monolith) |
| Auth | Devise + devise-argon2 |
| Authorization | CanCanCan (organizer + guest-by-token) |
| UI | Tailwind CSS, Hotwire (Turbo + Stimulus), Font Awesome 6 |
| Forms | Simple Form |
| Uploads | Active Storage |
| Jobs | Solid Queue |
| Observability | Sentry (production) |
| i18n | rails-i18n, devise-i18n (pt-BR, en, es) |
| Tests | RSpec, Factory Bot, Shoulda Matchers, Fuubar, SimpleCov |
| Deploy | Kamal + PostgreSQL (Railway also documented) |

---

## Project status

| Item | Status |
|------|--------|
| MVP (phases 1–7) | Done |
| Monetization | Free during validation ([ADR 0007](docs/adr/0007-free-during-validation.md)) |
| Test coverage | **≥ 80%** lines (currently ~95%) |
| CI | GitHub Actions — Brakeman, bundler-audit, RuboCop, RSpec |

---

## Requirements

- **Ruby** 4.0.1 ([`.ruby-version`](.ruby-version))
- **Bundler** 2.x
- **SQLite** (local dev) or **PostgreSQL 16** (Docker / production)
- **Node** is not required (importmap)

---

## Local development

```bash
git clone git@github.com:Sartori-RIA/juntos-family.git
cd juntos-family
bundle install
cp .env.example .env
bin/rails db:prepare
bin/dev
```

| Service | URL |
|---------|-----|
| App | http://localhost:3000 |
| MailCatcher (UI) | http://localhost:1080 |
| MailCatcher (SMTP) | localhost:1025 |

With `MAILCATCHER=1` in `.env`, mail goes over SMTP and jobs run **inline**. Without MailCatcher, messages land in `tmp/mail/`.

```bash
docker compose up -d mailcatcher   # catcher only; app via bin/dev
# or full stack:
docker compose up --build          # Rails + Postgres + MailCatcher
```

---

## Tests

```bash
bundle exec rspec          # 217 examples · SimpleCov → coverage/index.html
bin/ci                     # local pipeline (RuboCop, Brakeman, audit, RSpec)
```

| Tool | Use |
|-----------|-----|
| [Factory Bot](spec/factories/) | Test data (`create`, traits) |
| [Shoulda Matchers](spec/models/) | Associations and validations |
| [Fuubar](.rspec) | Terminal progress bar |
| [SimpleCov](spec/simplecov_setup.rb) | **80%** minimum line coverage |

Legacy fixtures in `spec/fixtures/` still work; new specs should use factories.

```bash
# Docker
docker compose run --rm web bundle exec rspec
```

---

## Docker (dev)

Full environment without a local Ruby install — Postgres + MailCatcher:

```bash
cp .env.example .env
docker compose up --build
```

| Service | Port |
|---------|-------|
| Web | 3000 |
| PostgreSQL | 5432 |
| MailCatcher UI / SMTP | 1080 / 1025 |

One-off commands:

```bash
docker compose run --rm web bin/rails db:migrate
docker compose run --rm web bin/rails console
docker compose run --rm web bundle exec rspec
```

`bin/load-dotenv` keeps Compose variables (e.g. `MAILCATCHER_HOST=mailcatcher`) instead of overwriting them with `localhost` from `.env`.

**Corrupt Postgres** (`duplicate key … id_seq`, migrate fails after an interrupted setup):

```bash
bin/docker-db-reset
# equivalent: docker compose down -v && docker compose up --build
```

The entrypoint uses `db:migrate` (not `schema:load`) for new setups. `DOCKER_PREPARE_TEST_DB=0` skips test-database prep on boot.

---

## Deploy

### Railway

Step-by-step: [`docs/guidelines/deploy-railway.md`](docs/guidelines/deploy-railway.md)

Summary: Postgres plugin → volume `/rails/storage` → env (`RAILS_MASTER_KEY`, `DATABASE_URL`, `ACTIVE_RECORD_ENCRYPTION_*`, `SOLID_QUEUE_IN_PUMA=true`, `RESEND_API_KEY`, `MAIL_FROM`).

### Kamal (VPS)

1. Edit [`config/deploy.yml`](config/deploy.yml) (host, registry, `APP_HOST`)
2. `.kamal/secrets`: `RAILS_MASTER_KEY`, `DB_PASSWORD`, `POSTGRES_PASSWORD`, `SENTRY_DSN`
3. `bin/kamal accessory boot db` → `bin/kamal setup`

Health check: `GET /up` · Errors: [Sentry](https://sentry.io) with `SENTRY_DSN`

---

## Internationalization

Default locale: **pt-BR**. Also: en, es.

Files live in `config/locales/<domain>/<locale>.yml` — see [`docs/guidelines/i18n-structure.md`](docs/guidelines/i18n-structure.md). Product UI stays multilingual; **developer docs are English**.

---

## Domain model

```
User → Events → Participants → Wishlist → WishlistItems
                    ↓
                  Draw → DrawAssignments
                    ↓
              DrawExclusions
```

Guests use a **token** (`/invites/:token`) and do not need an account.

---

## Documentation

| Resource | Path |
|---------|---------|
| Index | [`docs/README.md`](docs/README.md) |
| MVP plan | [`docs/plans/01-mvp-product.md`](docs/plans/01-mvp-product.md) |
| Guidelines | [`docs/guidelines/`](docs/guidelines/) |
| ADRs | [`docs/adr/`](docs/adr/) |
| Agent instructions | [`AGENTS.md`](AGENTS.md) |

---

## Conventions

- **Docs and code comments:** English
- **Product UI:** pt-BR / en / es via I18n
- Short commits; ship complete phases
- RuboCop (Omakase), Brakeman, and bundler-audit in CI
