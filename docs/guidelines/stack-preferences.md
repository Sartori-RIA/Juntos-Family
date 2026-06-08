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

## Formulários — Simple Form

- **Gem:** `simple_form`
- Config: `config/initializers/simple_form.rb` (`SimpleFormJuntos` — classes Tailwind)
- Preferir `simple_form_for` / `simple_form_with` em views
- I18n: `config/locales/simple_form.{pt-BR,en,es}.yml`

## Autorização — CanCanCan

- **Gem:** `cancancan` — `app/models/ability.rb`
- Organizer: CRUD em eventos próprios e recursos aninhados
- Guest: convite via token (`Ability.new(nil, participant:)`)
- Invitee logado: pendente — [plano](../plans/cancancan-authorization.md), [ADR 0010](../adr/0010-cancancan-authorization.md)

## Referências

- [ruby-rails-standards.md](ruby-rails-standards.md)
- [AGENTS.md](../../AGENTS.md)
