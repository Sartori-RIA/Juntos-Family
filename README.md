# Juntos Family

Plataforma para organizar eventos privados e amigo secreto — simples, mobile-first e pensada para famílias e grupos à distância.

> *Together, even when apart.*

[![CI](https://github.com/CookieCodeSistemas/juntos-family/actions/workflows/ci.yml/badge.svg)](https://github.com/CookieCodeSistemas/juntos-family/actions/workflows/ci.yml)
[![Ruby](https://img.shields.io/badge/Ruby-4.0.1-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![Rails](https://img.shields.io/badge/Rails-8.1-red?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)
[![RSpec](https://img.shields.io/badge/RSpec-217%20examples-brightgreen)](spec/)
[![Coverage](https://img.shields.io/badge/coverage-95%25%20(lines)-brightgreen)](coverage/index.html)
[![i18n](https://img.shields.io/badge/i18n-pt--BR%20%7C%20en%20%7C%20es-blue)](#internacionalização)
[![Status](https://img.shields.io/badge/status-MVP%20em%20validação-yellow)](#status-do-projeto)

> Badges de **RSpec** e **coverage** são estáticos por enquanto — atualize manualmente no README quando a suíte mudar. O badge de **CI** reflete o GitHub Actions em tempo real.

---

## O que é

O **Juntos** ajuda a planejar celebrações sem depender de grupos caóticos no WhatsApp:

- Criação de eventos com convites por link ou e-mail
- RSVP (confirmar / recusar / talvez)
- Listas de desejos com links de qualquer loja (HTTPS)
- Sorteio de amigo secreto com exclusões (casais, regras customizadas)
- Notificações por e-mail (convite, sorteio, lembretes)

Documentação completa: [`docs/README.md`](docs/README.md) · Visão de produto: [`docs/context/juntos-project-overview.md`](docs/context/juntos-project-overview.md)

---

## Stack

| Área | Tecnologia |
|------|------------|
| Backend | Rails 8.1 (monolith) |
| Auth | Devise + devise-argon2 |
| Autorização | CanCanCan (Organizer + Guest por token) |
| UI | Tailwind CSS, Hotwire (Turbo + Stimulus), Font Awesome 6 |
| Forms | Simple Form |
| Uploads | Active Storage |
| Jobs | Solid Queue |
| Observabilidade | Sentry (produção) |
| i18n | rails-i18n, devise-i18n (pt-BR, en, es) |
| Testes | RSpec, Factory Bot, Shoulda Matchers, Fuubar, SimpleCov |
| Deploy | Kamal + PostgreSQL |

---

## Status do projeto

| Item | Situação |
|------|----------|
| MVP (fases 1–7) | Concluído |
| Monetização | Gratuito na fase de validação ([ADR 0007](docs/adr/0007-free-during-validation.md)) |
| Cobertura de testes | **≥ 80%** linhas (atual ~95%) |
| CI | GitHub Actions — Brakeman, bundler-audit, RuboCop, RSpec |
| Próximos planos | [04 — Vinculação Google](docs/plans/04-google-account-linking/README.md) · [05 — Meet API](docs/plans/05-google-meet-calendar-api/README.md) |

---

## Requisitos

- **Ruby** 4.0.1 ([`.ruby-version`](.ruby-version))
- **Bundler** 2.x
- **SQLite** (dev local) ou **PostgreSQL 16** (Docker / produção)
- **Node** não é necessário (importmap)

---

## Desenvolvimento local

```bash
git clone git@github.com:CookieCodeSistemas/juntos-family.git
cd juntos-family
bundle install
cp .env.example .env
bin/rails db:prepare
bin/dev
```

| Serviço | URL |
|---------|-----|
| App | http://localhost:3000 |
| MailCatcher (UI) | http://localhost:1080 |
| MailCatcher (SMTP) | localhost:1025 |

Com `MAILCATCHER=1` no `.env`, e-mails são enviados via SMTP e jobs rodam **inline**. Sem MailCatcher, mensagens vão para `tmp/mail/`.

```bash
docker compose up -d mailcatcher   # só o catcher, app via bin/dev
# ou ambiente completo:
docker compose up --build          # Rails + Postgres + MailCatcher
```

---

## Testes

```bash
bundle exec rspec          # 217 examples · SimpleCov → coverage/index.html
bin/ci                     # pipeline local (RuboCop, Brakeman, audit, RSpec)
```

| Ferramenta | Uso |
|-----------|-----|
| [Factory Bot](spec/factories/) | Dados de teste (`create`, traits) |
| [Shoulda Matchers](spec/models/) | Associações e validações |
| [Fuubar](.rspec) | Progress bar no terminal |
| [SimpleCov](spec/simplecov_setup.rb) | Mínimo **80%** cobertura de linhas |

Fixtures legadas em `spec/fixtures/` continuam disponíveis; specs novos preferem factories.

```bash
# Docker
docker compose run --rm web bundle exec rspec
```

---

## Docker (dev)

Ambiente completo sem Ruby local — Postgres + MailCatcher:

```bash
cp .env.example .env
docker compose up --build
```

| Serviço | Porta |
|---------|-------|
| Web | 3000 |
| PostgreSQL | 5432 |
| MailCatcher UI / SMTP | 1080 / 1025 |

Comandos one-off:

```bash
docker compose run --rm web bin/rails db:migrate
docker compose run --rm web bin/rails console
docker compose run --rm web bundle exec rspec
```

O `bin/load-dotenv` preserva variáveis do Compose (ex.: `MAILCATCHER_HOST=mailcatcher`) — não sobrescreve com `localhost` do `.env`.

**Postgres corrompido** (`duplicate key … id_seq`, migrate falha após interrupção):

```bash
bin/docker-db-reset
# equivalente: docker compose down -v && docker compose up --build
```

O entrypoint usa `db:migrate` (não `schema:load`) para evitar esse estado em setups novos. `DOCKER_PREPARE_TEST_DB=0` desliga a preparação do banco de teste no boot.

---

## Deploy

### Railway

Guia passo a passo: [`docs/guidelines/deploy-railway.md`](docs/guidelines/deploy-railway.md)

Resumo: Postgres plugin → volume `/rails/storage` → envs (`RAILS_MASTER_KEY`, `DATABASE_URL`, `ACTIVE_RECORD_ENCRYPTION_*`, `SOLID_QUEUE_IN_PUMA=true`, `RESEND_API_KEY`, `MAIL_FROM`).

### Kamal (VPS)

1. Ajuste [`config/deploy.yml`](config/deploy.yml) (host, registry, `APP_HOST`)
2. `.kamal/secrets`: `RAILS_MASTER_KEY`, `DB_PASSWORD`, `POSTGRES_PASSWORD`, `SENTRY_DSN`
3. `bin/kamal accessory boot db` → `bin/kamal setup`

Health check: `GET /up` · Erros: [Sentry](https://sentry.io) com `SENTRY_DSN`

---

## Internacionalização

Locale padrão: **pt-BR**. Disponíveis: pt-BR, en, es.

Arquivos em `config/locales/<domínio>/<locale>.yml` — ver [`docs/guidelines/i18n-structure.md`](docs/guidelines/i18n-structure.md).

---

## Modelo de domínio

```
User → Events → Participants → Wishlist → WishlistItems
                    ↓
                  Draw → DrawAssignments
                    ↓
              DrawExclusions
```

Convidados acessam via **token** (`/invites/:token`) sem conta.

---

## Documentação

| Recurso | Caminho |
|---------|---------|
| Índice geral | [`docs/README.md`](docs/README.md) |
| Plano MVP | [`docs/plans/01-mvp-product.md`](docs/plans/01-mvp-product.md) |
| Guidelines | [`docs/guidelines/`](docs/guidelines/) |
| ADRs | [`docs/adr/`](docs/adr/) |
| Agentes / IA | [`AGENTS.md`](AGENTS.md) |

---

## Convenções

- **Documentação** em português · **Código** em inglês
- Commits curtos; entregas por fase completa
- RuboCop (Omakase), Brakeman e bundler-audit no CI

teste