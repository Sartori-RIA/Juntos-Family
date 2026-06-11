# Architecture Decision Records (ADRs)

Registro de decisões arquiteturais e de produto relevantes para o Juntos Family.

## Formato

Cada ADR segue a estrutura:

1. **Status** — Proposto | Aceito | Substituído | Depreciado
2. **Contexto** — Problema ou oportunidade
3. **Decisão** — O que foi decidido
4. **Consequências** — Impactos positivos, negativos e trade-offs
5. **Referências** — Links para contexto, planos ou ADRs relacionados

## Numeração

- `0001`, `0002`, … — sequencial, zero-padded
- Título em kebab-case no nome do arquivo

## Índice

### Produto & arquitetura

| ADR | Título | Status |
|-----|--------|--------|
| [0005](0005-rails-monolith-architecture.md) | Arquitetura Rails monolith | Aceito |
| [0006](0006-mvp-product-scope.md) | Escopo do MVP de produto | Aceito |
| [0007](0007-free-during-validation.md) | Gratuito durante fase de validação | Aceito |
| [0008](0008-wishlist-open-url-policy.md) | Wishlist: qualquer loja + segurança | Aceito |
| [0009](0009-devise-argon2-authentication.md) | Devise + devise-argon2 | Aceito |
| [0010](0010-cancancan-authorization.md) | Autorização CanCanCan | Aceito (planejado) |
| [0011](0011-google-oauth-sign-in.md) | Login com Google (OAuth 2.0) | Aceito |
| [0012](0012-google-calendar-oauth-tokens.md) | Tokens OAuth Google Calendar (Meet) | Aceito |
| [0013](0013-admin-analytics-policy.md) | Painel admin e analytics first-party | Aceito |
| [0014](0014-stripe-freemium-billing.md) | Cobrança Stripe (freemium por eventos) | Aceito |

### Monetização (pós-validação)

| ADR | Título | Status |
|-----|--------|--------|
| [0001](0001-affiliate-monetization-strategy.md) | Monetização via afiliados em wishlists | Aceito |
| [0002](0002-hybrid-revenue-model.md) | Modelo híbrido de receita | Aceito |
| [0003](0003-wishlist-mvp-scope.md) | Escopo técnico wishlist + afiliados | Aceito |
| [0004](0004-brazil-marketplace-priority.md) | Prioridade afiliados Brasil | Aceito |

## Criar um novo ADR

1. Copie a estrutura de um ADR existente
2. Incremente o número
3. Abra PR ou discuta antes de marcar como **Aceito**
4. Atualize este índice e [`docs/README.md`](../README.md)
