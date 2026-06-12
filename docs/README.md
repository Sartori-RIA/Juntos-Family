# Documentação — Juntos Family

Índice central de contexto de produto, decisões de arquitetura, guidelines e planos de desenvolvimento.

> **Idioma:** documentação para IA em **português**; código em **inglês** — [guidelines/language-conventions.md](guidelines/language-conventions.md)  
> **Regra:** mudanças de código alinhadas aos ADRs e guidelines. Novas decisões significativas → ADR antes da implementação.  
> **Entregas:** fases completas, commits curtos — [guidelines/git-workflow.md](guidelines/git-workflow.md)

## Estrutura

| Pasta | Propósito |
|-------|-----------|
| [`context/`](context/) | Contexto de negócio e produto (fonte de verdade do stakeholder) |
| [`adr/`](adr/) | Architecture Decision Records — decisões registradas |
| [`guidelines/`](guidelines/) | Princípios de UX, produto e transparência |
| [`plans/`](plans/) | Planos de implementação e roadmap técnico |

## Contexto

| Documento | Descrição |
|-----------|-----------|
| [**Juntos — Project Overview**](context/juntos-project-overview.md) | Visão geral, MVP, stack, métricas, posicionamento |
| [Affiliate Wishlist Monetization](context/affiliate-wishlist-monetization.md) | Monetização via afiliados (pós-validação) |

## ADRs

### Produto & arquitetura

| ADR | Título | Status |
|-----|--------|--------|
| [0005](adr/0005-rails-monolith-architecture.md) | Arquitetura Rails monolith | Aceito |
| [0006](adr/0006-mvp-product-scope.md) | Escopo do MVP de produto | Aceito |
| [0007](adr/0007-free-during-validation.md) | Gratuito durante fase de validação | Aceito |
| [0008](adr/0008-wishlist-open-url-policy.md) | Wishlist: qualquer loja + validação de segurança | Aceito |
| [0009](adr/0009-devise-argon2-authentication.md) | Devise + devise-argon2 | Aceito |
| [0010](adr/0010-cancancan-authorization.md) | Autorização CanCanCan | Aceito |
| [0011](adr/0011-google-oauth-sign-in.md) | Login com Google (OAuth 2.0) | Aceito |
| [0012](adr/0012-google-calendar-oauth-tokens.md) | Tokens OAuth Google Calendar (Meet) | Aceito |
| [0013](adr/0013-admin-analytics-policy.md) | Painel admin e analytics first-party | Aceito |
| [0014](adr/0014-stripe-freemium-billing.md) | Cobrança Stripe (freemium por eventos) | Aceito |
| [0015](adr/0015-adaflow-invoicing.md) | NFS-e via Adaflow (pós-pagamento Stripe) | Aceito _(API pendente)_ |

### Monetização (pós-validação)

| ADR | Título | Status |
|-----|--------|--------|
| [0001](adr/0001-affiliate-monetization-strategy.md) | Monetização via afiliados em wishlists | Aceito |
| [0002](adr/0002-hybrid-revenue-model.md) | Modelo híbrido de receita | Aceito |
| [0003](adr/0003-wishlist-mvp-scope.md) | Escopo técnico wishlist + afiliados | Aceito |
| [0004](adr/0004-brazil-marketplace-priority.md) | Prioridade afiliados Brasil (não whitelist URL) | Aceito |

## Guidelines

### Produto & UX

- [Filosofia de produto](guidelines/product-philosophy.md)
- [Princípios de UX](guidelines/ux-principles.md)
- [UX de monetização](guidelines/monetization-ux.md)
- [Transparência de afiliados](guidelines/affiliate-transparency.md)

### Engenharia & processo

- [Convenções de idioma](guidelines/language-conventions.md) — docs PT, código EN
- [Git workflow](guidelines/git-workflow.md) — commits curtos, entregas completas
- [Ruby & Rails standards](guidelines/ruby-rails-standards.md) — Rails Guide, RuboCop, Brakeman, bundler-audit
- [Stack preferences](guidelines/stack-preferences.md) — Argon2, RSpec, Active Storage
- [Estrutura I18n](guidelines/i18n-structure.md)
- [Segurança de URLs na wishlist](guidelines/wishlist-url-security.md)
- [Deploy Railway](guidelines/deploy-railway.md)

## Planos

Índice completo com status: [**docs/plans/README.md**](plans/README.md)

| Nº | Plano | Status | Fase |
|----|-------|--------|------|
| 01 | [**MVP Produto**](plans/01-mvp-product.md) | completo | eventos, sorteio, wishlist, emails |
| 02 | [CanCanCan](plans/02-cancancan-authorization/README.md) | completo | autorização + hardening |
| 03 | [Landing, Google Sign-In e Meet](plans/03-landing-google-meet.md) | completo | landing, OAuth, Meet manual |
| 04 | [Vinculação conta Google](plans/04-google-account-linking/README.md) | completo | link / unlink / onboarding |
| 05 | [Meet automático (Calendar API)](plans/05-google-meet-calendar-api/README.md) | completo | Meet via API |
| 06 | [Notificações pós-sorteio](plans/06-post-draw-rsvp-wishlist-notifications/README.md) | completo | wishlist + RSVP pós-sorteio |
| 07 | [Painel admin & analytics](plans/07-admin-analytics-dashboard/README.md) | completo | métricas e ops |
| 08 | [Wishlist com afiliados](plans/08-wishlist-affiliate-mvp.md) | aguardando | pós-validação |
| 09 | [Wishlist flexível + teto](plans/09-wishlist-flexibility/README.md) | completo | URL opcional, teto presente |
| 10 | [Templates de e-mail](plans/10-email-templates.md) | completo | layout de marca |
| 11 | [Exclusão de conta](plans/11-account-deletion/README.md) | completo | LGPD |
| 12 | [Cobrança Stripe](plans/12-stripe-billing/README.md) | aguardando | landing · cupons admin · 3 grátis · R$ 10 · R$ 100/ano |
| 99 | [Backlog](plans/99-backlog.md) · [Roadmap](plans/99-future-enhancements.md) | índice | fila + visão |

**Valores de status:** `aguardando` · `em progresso` · `completo` — ver [plans/README.md](plans/README.md).

## Como contribuir com documentação

1. **Novo contexto de negócio** → `docs/context/`
2. **Decisão arquitetural ou de produto** → novo ADR em `docs/adr/`
3. **Princípio ou regra de UX** → `docs/guidelines/`
4. **Plano de implementação** → `docs/plans/`
