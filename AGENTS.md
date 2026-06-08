# AGENTS.md — Juntos Family

Instruções para agentes de IA. **Documentação em português; código em inglês.**

## Stack (preferências)

| Área | Escolha |
|------|---------|
| Senhas | **Devise + devise-argon2** (padrão Ubuteco) |
| Testes | **RSpec** (`spec/`) |
| I18n | `config/locales/<domínio>/<locale>.yml` (pt-BR, en, es) |
| Uploads | **Active Storage** |
| Autorização | **CanCanCan** — futuro, não MVP |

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
3. Plano ativo: [`docs/plans/mvp-product.md`](docs/plans/mvp-product.md)

## Comandos

```bash
bundle exec rspec    # testes
bin/ci               # pipeline local
bin/dev              # servidor + tailwind
```

## Fase atual

MVP gratuito — Fase 1 concluída; próximo: **Fase 2 (Eventos)**.

## Modelo de domínio

```
User → Events → Participants → Wishlist (futuro)
```

## Segurança wishlist

[`docs/guidelines/wishlist-url-security.md`](docs/guidelines/wishlist-url-security.md)
