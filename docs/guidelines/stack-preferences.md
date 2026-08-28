# Stack preferences

Library and pattern decisions adopted in Juntos Family.

## Authentication — Devise + devise-argon2

- **Gems:** `devise`, `devise-argon2` (~> 2.0)
- **Pattern:** same as Ubuteco
- Modules: `database_authenticatable`, `registerable`, `recoverable`, `rememberable`, `validatable`, `:argon2`
- Optional pepper: `ENV["ARGON2_SECRET_KEY"]`
- Routes: `devise_for :users`
- Views: `app/views/devise/` (customized)
- I18n: `config/locales/views/devise/` (custom UI; default messages via `devise-i18n`)

See [ADR 0009](../adr/0009-devise-argon2-authentication.md).

## Tests — RSpec

- **Gems:** `rspec-rails`, `factory_bot_rails`, `shoulda-matchers`, `simplecov`, `fuubar`
- Specs in `spec/` (models, requests, services, jobs, mailers, helpers)
- Factories in `spec/factories/`; legacy fixtures in `spec/fixtures/`
- Minimum coverage: **80%** of lines (`spec/simplecov_setup.rb`)
- Command: `bundle exec rspec` (Fuubar formatter)
- Report: `coverage/index.html` after the suite

## I18n — files by domain and locale

- **Gems:** `rails-i18n` (dates, numbers, AR errors), `devise-i18n` (Devise messages)
- App-specific copy: `config/locales/` by domain (see below)

See [i18n-structure.md](i18n-structure.md).

## Uploads — Active Storage

- Event covers and other files via **Active Storage**
- Event cover: JPEG/PNG/WebP, max 5 MB, up to 4096 px — server-side validation (`Events::CoverAttachmentValidator`) before save
- **Production:** `ACTIVE_STORAGE_SERVICE=amazon` + `AWS_*` (S3); dev/local uses disk under `storage/`

## Forms — Simple Form

- **Gem:** `simple_form`
- Config: `config/initializers/simple_form.rb` (`SimpleFormJuntos` — Tailwind classes)
- Prefer `simple_form_for` / `simple_form_with` in views
- I18n: `config/locales/simple_form.{pt-BR,en,es}.yml`

## Icons — Font Awesome 6 Free

- Self-hosted assets: `app/assets/vendor/fontawesome/` (Propshaft: `fontawesome/css/*.min.css`, `fontawesome/webfonts/`)
- Helper: `IconHelper#fa_icon`, `#icon_with_label`
- Layout: load **after** Tailwind — `fontawesome/css/fontawesome.min` + `fontawesome/css/solid.min` (+ `brands.min` for social networks)
- Minimum bundle: **solid** + **brands**; do not use `all.min.css` (conflicts with Tailwind utilities such as `.sr-only`)

## Authorization — CanCanCan

- **Gem:** `cancancan` — `app/models/ability.rb`
- Organizer: CRUD on own events and nested resources
- Guest: invite via token (`Ability.new(user, participant:)` — guest + user when signed in)
- Signed-in invitee: `/my/invites`, link by email — [plan](../plans/02-cancancan-authorization/README.md), [ADR 0010](../adr/0010-cancancan-authorization.md)

## Social login — Google OAuth

- **Gems:** `omniauth-google-oauth2`, `omniauth-rails_csrf_protection`
- Identities: `user_identities` (provider `google_oauth2`)
- ENV: `GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`
- Callback: `/users/auth/google_oauth2/callback`
- Phase 2 scopes: `email`, `profile` — no Calendar

See [ADR 0011](../adr/0011-google-oauth-sign-in.md), [landing plan](../plans/03-landing-google-meet.md).

## Rate limiting — Rack::Attack

- **Gem:** `rack-attack` — `config/initializers/rack_attack.rb`
- Throttles: login, sign-up, password reset, invites, wishlist
- Off in `test`; cache via `Rails.cache` (Solid Cache in production)

## Error monitoring — Sentry

- **Gems:** `sentry-ruby`, `sentry-rails` — `config/initializers/sentry.rb`
- Active only in **production** with `SENTRY_DSN` (Kamal secret)
- Optional performance tracing: `SENTRY_TRACES_SAMPLE_RATE` (default `0`)
- Optional release: `SENTRY_RELEASE` (e.g. git SHA at deploy)
- User context: `id` only (no PII); params filtered via `filter_parameters`

## References

- [ruby-rails-standards.md](ruby-rails-standards.md)
- [AGENTS.md](../../AGENTS.md)
