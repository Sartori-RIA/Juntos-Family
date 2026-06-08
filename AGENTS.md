# AGENTS.md — Juntos Family

Instruções para agentes de IA. **Escrever documentação em português; código em inglês.**

## O que é o Juntos

Plataforma para organizar **eventos privados e amigo secreto** entre famílias e grupos à distância — experiência social, emocional e mobile-first. **Não** é um gerador genérico de sorteio nem um app de ecommerce.

- Visão: [`docs/context/juntos-project-overview.md`](docs/context/juntos-project-overview.md)
- Índice: [`docs/README.md`](docs/README.md)

## Convenções obrigatórias

| Área | Idioma |
|------|--------|
| ADRs, guidelines, planos, AGENTS | Português |
| Código, commits, testes, I18n keys | Inglês |
| UI (strings) | Português (`pt-BR`) |

Detalhes: [`language-conventions.md`](docs/guidelines/language-conventions.md) · [`ruby-rails-standards.md`](docs/guidelines/ruby-rails-standards.md)

## Git e entregas

- Commits **curtos**, inglês, imperativo, ≤ 50 chars no assunto
- **Entregar fases completas** — sem PRs parciais que quebram fluxo
- **`bin/ci` verde** antes de PR (RuboCop, bundler-audit, Brakeman, testes)
- Ver [`docs/guidelines/git-workflow.md`](docs/guidelines/git-workflow.md)

## Stack

- Ruby on Rails 8 monolith (ERB + Hotwire + TailwindCSS)
- PostgreSQL, Solid Queue, Kamal

## Antes de codificar

1. [`docs/README.md`](docs/README.md)
2. ADRs **0005–0008** para MVP
3. [`docs/guidelines/`](docs/guidelines/)
4. Plano ativo: [`docs/plans/mvp-product.md`](docs/plans/mvp-product.md)

## Fase atual: MVP de validação

- Produto **100% gratuito** — sem billing, sem afiliados ([ADR 0007](docs/adr/0007-free-during-validation.md))
- Escopo: eventos, participantes, RSVP, sorteio, wishlist pessoal, emails
- Wishlist: **qualquer loja** com `Wishlist::UrlSafetyValidator` ([ADR 0008](docs/adr/0008-wishlist-open-url-policy.md))
- Afiliados (ML/Shopee/Amazon BR) só pós-validação — não confundir com whitelist de URL

## Wishlist — segurança de URLs

- Aceitar lojas diversas (Magalu, lojas locais, etc.)
- Bloquear: `javascript:`, localhost, IPs privados, extensões perigosas (`.sh`, `.exe`, …)
- **Nunca** fetch/execução server-side de URL do usuário no MVP
- Links: `rel="noopener noreferrer nofollow"`
- Implementação: [`docs/guidelines/wishlist-url-security.md`](docs/guidelines/wishlist-url-security.md)

## Regras de implementação

- Mobile-first — [`ux-principles.md`](docs/guidelines/ux-principles.md)
- Sorteio: `app/services/draw/`
- Wishlist URLs: `app/services/wishlist/url_safety_validator.rb`
- Afiliados (futuro): `app/services/affiliate/`
- ADR antes de decisões arquiteturais novas
- Secrets via credentials/env — nunca commitar

## Modelo de domínio (referência)

```
Event → Participants → Wishlist → WishlistItems
Event → Draw → DrawAssignments
```

## Convenções de código

- MVC Rails; diff mínimo; nomes em inglês — [ruby-rails-standards.md](docs/guidelines/ruby-rails-standards.md)
- Rails Guide + RuboCop Omakase (`.rubocop.yml`)
- Segurança: `bin/bundler-audit`, `bin/brakeman` — rodar via `bin/ci` antes de PR
- Testes para sorteio e validação de URL (casos aceitos + bloqueados)
