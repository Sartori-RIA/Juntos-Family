# AGENTS.md — Juntos Family

Instruções para agentes de IA. **Documentação em português; código em inglês.**

## Stack (preferências)

| Área | Escolha |
|------|---------|
| Senhas | **Devise + devise-argon2** (padrão Ubuteco) |
| Testes | **RSpec** + Factory Bot, Shoulda, Fuubar (`spec/`) |
| Cobertura | **SimpleCov** (mín. 80% linhas) |
| N+1 (dev) | **Bullet** |
| I18n | `config/locales/<domínio>/<locale>.yml` (pt-BR, en, es) + `rails-i18n`, `devise-i18n` |
| Formulários | **Simple Form** (`simple_form`) |
| Uploads | **Active Storage** |
| Autorização | **CanCanCan** — Organizer + Guest (token) + Invitee (logado) |
| Login social | **Google OAuth** — `omniauth-google-oauth2`, `user_identities` ([ADR 0011](docs/adr/0011-google-oauth-sign-in.md)) |
| Meet automático | **Google Calendar API** — tokens criptografados, toggle opt-in ([ADR 0012](docs/adr/0012-google-calendar-oauth-tokens.md)) |
| Rate limit | **Rack::Attack** — login, convites, wishlist |
| Error monitoring | **Sentry** (`sentry-ruby`, `sentry-rails`) — produção com `SENTRY_DSN` |

Detalhes: [`docs/guidelines/stack-preferences.md`](docs/guidelines/stack-preferences.md)

## O que é o Juntos

Plataforma para eventos privados e amigo secreto — social, mobile-first.

- Visão: [`docs/context/juntos-project-overview.md`](docs/context/juntos-project-overview.md)
- Índice: [`docs/README.md`](docs/README.md)

## Convenções

- Docs PT / código EN — [`language-conventions.md`](docs/guidelines/language-conventions.md)
- Rails Guide + RuboCop + Brakeman + bundler-audit — [`ruby-rails-standards.md`](docs/guidelines/ruby-rails-standards.md)
- Git: commits curtos, fases completas — [`git-workflow.md`](docs/guidelines/git-workflow.md)
- I18n — [`i18n-structure.md`](docs/guidelines/i18n-structure.md)

## Antes de codificar

1. [`docs/README.md`](docs/README.md)
2. ADRs **0005–0008**
3. Planos: [`docs/plans/README.md`](docs/plans/README.md) · backlog: [`99-backlog.md`](docs/plans/99-backlog.md) · próximo: [`12`](docs/plans/12-stripe-billing/README.md) · afiliados: [`08`](docs/plans/08-wishlist-affiliate-mvp.md)

## Comandos

```bash
bundle exec rspec    # testes (SimpleCov → coverage/index.html)
bin/ci               # pipeline local
bin/dev              # servidor + tailwind (local)
bin/rails demo:seed  # contas e eventos de demonstração (development only)
```

Limite de eventos: máx. **3 ativos** por organizador (`Users::EventEntitlement`). Em dev local, `EVENT_LIMIT_DISABLED=1` no `.env` remove o teto.

### Docker (dev)

Ambiente completo (Rails + **PostgreSQL** + MailCatcher) sem instalar Ruby localmente:

```bash
cp .env.example .env
docker compose up --build
# App: http://localhost:3000 — MailCatcher: http://localhost:1080 — Postgres: localhost:5432
```

Comandos one-off (migrate, console, rspec):

```bash
docker compose run --rm web bin/rails db:migrate
docker compose run --rm web bundle exec rspec
docker compose run --rm web bin/rails console
```

Volumes: código em `/rails`; gems em `bundle`; dados Postgres em `postgres_data`.

Postgres em estado parcial (seq órfã após `schema:load` interrompido): `bin/docker-db-reset` ou `docker compose down -v && docker compose up --build`.

Local sem Docker continua com **SQLite** (`storage/*.sqlite3`).

### Email (dev — local ou Docker)

```bash
docker compose up -d mailcatcher   # SMTP :1025, UI http://localhost:1080
cp .env.example .env             # MAILCATCHER=1 (Foreman carrega via bin/dev)
bin/dev
```

Sem MailCatcher, emails vão para `tmp/mail/` (delivery `:file`).

Com `MAILCATCHER=1`, jobs rodam **inline** (envio imediato no clique). Reinicie `bin/dev` após mudar `.env`.

### Google Sign-In (opcional)

```bash
# .env — habilita botões "Continuar com Google"
GOOGLE_OAUTH_CLIENT_ID=...
GOOGLE_OAUTH_CLIENT_SECRET=...
```

Redirect URI (dev): `http://localhost:3000/users/auth/google_oauth2/callback` — ver [ADR 0011](docs/adr/0011-google-oauth-sign-in.md).

## Fase atual

MVP gratuito — Fases 1–7 **completo**. Épicos **02**–**07**, **09**–**11** e **06** completos. Próximo: [12 — Stripe](docs/plans/12-stripe-billing/README.md), [08 — afiliados](docs/plans/08-wishlist-affiliate-mvp.md) ou deploy MVP.

Planos e status: [`docs/plans/README.md`](docs/plans/README.md)

## Deploy

### Railway (recomendado para MVP)

1. Crie serviço web + plugin **Postgres** no [Railway](https://railway.com)
2. Volume persistente: mount **`/rails/storage`**
3. Variáveis: `RAILS_MASTER_KEY`, `DATABASE_URL` (automática), `ACTIVE_RECORD_ENCRYPTION_*`, `SOLID_QUEUE_IN_PUMA=true`, `RESEND_API_KEY`, `MAIL_FROM`
4. Push na branch conectada — health check `GET /up`

Guia completo: [`docs/guidelines/deploy-railway.md`](docs/guidelines/deploy-railway.md)

### Kamal + Postgres (VPS)

1. Ajuste `config/deploy.yml` (host, registry, `APP_HOST`)
2. `.kamal/secrets`: `RAILS_MASTER_KEY`, `DB_PASSWORD`, `POSTGRES_PASSWORD` (mesmo valor), `SENTRY_DSN`, `GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`
3. `bin/kamal accessory boot db` → `bin/kamal setup`

Health check: `GET /up`. Erros em produção: **Sentry** (`SENTRY_DSN`) + logs via `Rails.error`.

## Modelo de domínio

```
User → Events → Participants → Wishlist (futuro)
```

## Segurança wishlist

[`docs/guidelines/wishlist-url-security.md`](docs/guidelines/wishlist-url-security.md)
