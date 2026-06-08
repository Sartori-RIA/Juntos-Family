# Preferências de stack

Decisões de bibliotecas e padrões adotados no Juntos Family.

## Autenticação — Argon2

- **Gem:** `argon2` (não `bcrypt`)
- **Concern:** `AuthenticatableWithArgon2` em `app/models/concerns/`
- Senhas hasheadas com Argon2id via `Argon2::Password.create`
- Verificação via `#authenticate(password)` no model

## Testes — RSpec

- **Gem:** `rspec-rails`
- Specs em `spec/` (models, requests, services)
- Fixtures em `spec/fixtures/`
- Comando: `bundle exec rspec` (também em `bin/ci` e CI GitHub)
- **Não** usar Minitest / pasta `test/`

## I18n — arquivos por domínio e locale

Estrutura em `config/locales/`:

```
config/locales/
  app/                    # nome, tagline
    pt-BR.yml en.yml es.yml
  models/user/
    pt-BR.yml en.yml es.yml
  views/home/
  views/sessions/
  mailers/application/
  errors/
```

Regra: **um par locale + domínio por arquivo**, chaves aninhadas sob o locale raiz (`pt-BR:`, `en:`, `es:`).

Detalhes: [i18n-structure.md](i18n-structure.md)

## Uploads — Active Storage

- Capas de evento e demais arquivos via **Active Storage**
- `has_one_attached` / `has_many_attached` nos models
- Service `:local` em dev/test; configurar cloud em produção quando necessário

## Autorização — CanCanCan (futuro)

- **Gem:** `cancancan` — **não** no escopo do MVP inicial
- Planejado para Fase 2+ (organizador vs participante, edição de evento, wishlist)
- Ao introduzir: ADR + abilities em `app/models/ability.rb`

## Referências

- [ruby-rails-standards.md](ruby-rails-standards.md)
- [language-conventions.md](language-conventions.md)
- [AGENTS.md](../../AGENTS.md)
