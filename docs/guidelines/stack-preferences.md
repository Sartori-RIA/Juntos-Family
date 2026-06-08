# Preferências de stack

Decisões de bibliotecas e padrões adotados no Juntos Family.

## Autenticação — Devise + devise-argon2

- **Gems:** `devise`, `devise-argon2` (~> 2.0)
- **Padrão:** igual ao Ubuteco
- Módulos: `database_authenticatable`, `registerable`, `recoverable`, `rememberable`, `validatable`, `:argon2`
- Pepper opcional: `ENV["ARGON2_SECRET_KEY"]`
- Rotas: `devise_for :users`
- Views: `app/views/devise/` (customizadas)
- I18n: `config/locales/views/devise/`

Ver [ADR 0009](../adr/0009-devise-argon2-authentication.md).

## Testes — RSpec

- **Gem:** `rspec-rails`
- Specs em `spec/` (models, requests, services)
- Fixtures em `spec/fixtures/`
- Comando: `bundle exec rspec`

## I18n — arquivos por domínio e locale

Ver [i18n-structure.md](i18n-structure.md).

## Uploads — Active Storage

- Capas de evento e demais arquivos via **Active Storage**

## Autorização — CanCanCan (futuro)

- **Gem:** `cancancan` — **não** no escopo do MVP inicial
- Planejado para organizador vs participante

## Referências

- [ruby-rails-standards.md](ruby-rails-standards.md)
- [AGENTS.md](../../AGENTS.md)
