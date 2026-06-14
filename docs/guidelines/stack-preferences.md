# Preferências de stack

Decisões de bibliotecas e padrões adotados no Juntos Family.

## Autenticação — Devise + devise-argon2

- **Gems:** `devise`, `devise-argon2` (~> 2.0)
- **Padrão:** igual ao Ubuteco
- Módulos: `database_authenticatable`, `registerable`, `recoverable`, `rememberable`, `validatable`, `:argon2`
- Pepper opcional: `ENV["ARGON2_SECRET_KEY"]`
- Rotas: `devise_for :users`
- Views: `app/views/devise/` (customizadas)
- I18n: `config/locales/views/devise/` (UI customizada; mensagens padrão via `devise-i18n`)

Ver [ADR 0009](../adr/0009-devise-argon2-authentication.md).

## Testes — RSpec

- **Gems:** `rspec-rails`, `factory_bot_rails`, `shoulda-matchers`, `simplecov`, `fuubar`
- Specs em `spec/` (models, requests, services, jobs, mailers, helpers)
- Factories em `spec/factories/`; fixtures legadas em `spec/fixtures/`
- Cobertura mínima: **80%** linhas (`spec/simplecov_setup.rb`)
- Comando: `bundle exec rspec` (formatter Fuubar)
- Relatório: `coverage/index.html` após a suíte

## I18n — arquivos por domínio e locale

- **Gems:** `rails-i18n` (datas, números, erros AR), `devise-i18n` (mensagens Devise)
- Copy customizado do app: `config/locales/` por domínio (ver abaixo)

Ver [i18n-structure.md](i18n-structure.md).

## Uploads — Active Storage

- Capas de evento e demais arquivos via **Active Storage**
- Capa de evento: JPEG/PNG/WebP, máx. 5 MB, até 4096 px — validação server-side (`Events::CoverAttachmentValidator`) antes do save
- **Produção:** `ACTIVE_STORAGE_SERVICE=amazon` + `AWS_*` (S3); dev/local usa disco em `storage/`

## Formulários — Simple Form

- **Gem:** `simple_form`
- Config: `config/initializers/simple_form.rb` (`SimpleFormJuntos` — classes Tailwind)
- Preferir `simple_form_for` / `simple_form_with` em views
- I18n: `config/locales/simple_form.{pt-BR,en,es}.yml`

## Ícones — Font Awesome 6 Free

- Assets self-hosted: `app/assets/vendor/fontawesome/` (Propshaft: `fontawesome/css/*.min.css`, `fontawesome/webfonts/`)
- Helper: `IconHelper#fa_icon`, `#icon_with_label`
- Layout: carregar **depois** do Tailwind — `fontawesome/css/fontawesome.min` + `fontawesome/css/solid.min` (+ `brands.min` para redes sociais)
- Bundle mínimo: **solid** + **brands**; não usar `all.min.css` (conflita com utilitários Tailwind como `.sr-only`)

## Autorização — CanCanCan

- **Gem:** `cancancan` — `app/models/ability.rb`
- Organizer: CRUD em eventos próprios e recursos aninhados
- Guest: convite via token (`Ability.new(user, participant:)` — guest + user quando logado)
- Invitee logado: `/my/invites`, vínculo por e-mail — [plano](../plans/02-cancancan-authorization/README.md), [ADR 0010](../adr/0010-cancancan-authorization.md)

## Login social — Google OAuth

- **Gems:** `omniauth-google-oauth2`, `omniauth-rails_csrf_protection`
- Identidades: `user_identities` (provider `google_oauth2`)
- ENV: `GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`
- Callback: `/users/auth/google_oauth2/callback`
- Escopos Fase 2: `email`, `profile` — sem Calendar

Ver [ADR 0011](../adr/0011-google-oauth-sign-in.md), [plano landing](../plans/03-landing-google-meet.md).

## Rate limiting — Rack::Attack

- **Gem:** `rack-attack` — `config/initializers/rack_attack.rb`
- Throttles: login, cadastro, reset de senha, convites, wishlist
- Desligado em `test`; cache via `Rails.cache` (Solid Cache em produção)

## Error monitoring — Sentry

- **Gems:** `sentry-ruby`, `sentry-rails` — `config/initializers/sentry.rb`
- Ativo só em **production** com `SENTRY_DSN` (secret Kamal)
- Performance tracing opcional: `SENTRY_TRACES_SAMPLE_RATE` (padrão `0`)
- Release opcional: `SENTRY_RELEASE` (ex.: git SHA no deploy)
- Contexto de usuário: `id` apenas (sem PII); params filtrados via `filter_parameters`

## Referências

- [ruby-rails-standards.md](ruby-rails-standards.md)
- [AGENTS.md](../../AGENTS.md)
