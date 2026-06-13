# Backlog — Juntos Family

**Nº:** 99  
**Arquivo:** `99-backlog.md`  
**Tipo:** fila priorizada de ideias (não é plano de entrega único)  
**Atualizar:** ao promover item → criar/sub-plano e marcar status aqui

Itens **sem** sub-plano dedicado ficam nesta fila até virarem épico (`NN-`) ou sub-plano (`NNx-`).

> Temas de longo prazo: [99 — Roadmap temático](./99-future-enhancements.md)  
> Índice de planos: [README.md](./README.md)

---

## Como ler

| Campo | Significado |
|-------|-------------|
| **ID** | `BL-###` — referência em issues/PRs |
| **Status** | `ideia` · `validar` · `planejado` · `em progresso` · `entregue` · `descartado` |
| **Destino** | Sub-plano, épico, ou permanece no backlog |

---

## Em execução / próximo

| ID | Título | Status | Prioridade | Destino |
|----|--------|--------|------------|---------|
| BL-057 | Cobrança Stripe (planos landing · cupons admin · 3 grátis · R$ 10/evento · R$ 100/ano) | planejado | P2 | [12](./12-stripe-billing/README.md) — PR #10 |
| BL-066 | SEO básico (sitemap · robots · canonical · JSON-LD · noindex app) | em progresso | P3 | Branch `feature/seo-basics` |
| BL-015 | Wishlist afiliados (MVP monetização) | ideia | P3 | [08](./08-wishlist-affiliate-mvp.md) |

---

## Entregues (referência)

| ID | Título | Status | Destino |
|----|--------|--------|---------|
| BL-001 | Hardening CanCanCan (views + IDOR) | entregue | [02e](./02-cancancan-authorization/02e-authorization-hardening.md) |
| BL-002 | Vincular Google em Minha conta | entregue | [04a](./04-google-account-linking/04a-google-link-my-account.md) |
| BL-003 | Desvincular Google | entregue | [04b](./04-google-account-linking/04b-google-unlink.md) |
| BL-004 | ADR 0012 + tokens Calendar | entregue | [05a](./05-google-meet-calendar-api/05a-calendar-tokens-adr.md) |
| BL-005 | OAuth Calendar + Meet automático | entregue | [05b](./05-google-meet-calendar-api/05b-calendar-oauth.md) → [05c](./05-google-meet-calendar-api/05c-meet-create-on-event.md) |
| BL-013 | Painel admin overview | entregue | [07a](./07-admin-analytics-dashboard/07a-admin-foundation.md) |
| BL-014 | Analytics event log + agregados | entregue | [07b](./07-admin-analytics-dashboard/07b-platform-events-aggregates.md) |
| BL-052 | Wishlist: URL opcional + loja física | entregue | [09a](./09-wishlist-flexibility/09a-optional-url-store-items.md) |
| BL-053 | Evento: teto por presente | entregue | [09b](./09-wishlist-flexibility/09b-event-gift-budget-cap.md) |
| BL-054 | Template de e-mail transacional | entregue | [10](./10-email-templates.md) _(smoke staging opcional)_ |
| BL-055 | Exclusão de conta (LGPD) | entregue | [11](./11-account-deletion/README.md) |
| BL-042 | Termos + política de privacidade | entregue | `/terms` + `/privacy` |
| BL-010 | E-mail wishlist atualizada pós-sorteio | entregue | [06a](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) |
| BL-011 | Alertas desistência pós-sorteio | entregue | [06b](./06-post-draw-rsvp-wishlist-notifications/06b-rsvp-decline-alerts.md) |
| BL-012 | UI resorteio / transferência de par | entregue | [06c](./06-post-draw-rsvp-wishlist-notifications/06c-draw-reassignment-ui.md) |
| BL-056 | Melhorar `validates` nos forms | entregue | `Event`, `WishlistItem`, `Participant` — limites decimal/varchar |
| BL-058 | Limite 3 eventos ativos (anti-abuso pré-Stripe) | entregue | `Users::EventEntitlement` — base [12a](./12-stripe-billing/12a-freemium-entitlements.md) |
| BL-059 | PWA mínimo (manifest + ícones + installability) | entregue | PR #11 — `/manifest`, SW registro, layouts |

---

## SEO & descoberta orgânica

| ID | Título | Status | Prioridade | Notas |
|----|--------|--------|------------|-------|
| BL-067 | Google Search Console + envio de sitemap | ideia | P3 | Operacional pós-deploy — verificar domínio, monitorar indexação |
| BL-068 | Conteúdo SEO (landing pages / blog) | ideia | P4 | Long-tail “amigo secreto”, wishlist — ver [BL-040](#) |
| BL-069 | OG image 1200×630 + `WebSite` schema | ideia | P4 | Preview social ideal; busca por nome da marca |

---

## Wishlist & presentes

| ID | Título | Status | Prioridade | Notas |
|----|--------|--------|------------|-------|
| BL-020 | Product preview cards (OG/oEmbed) | ideia | P3 | ADR: scraping vs API |
| BL-021 | Categorias e prioridade na wishlist | ideia | P3 | Drag-and-drop |
| BL-022 | Gift suggestions por interesses | ideia | P4 | Risco ad-driven — ADR |
| BL-023 | Expansão marketplaces (US/EU/BR+) | ideia | P4 | Um `LinkBuilder` por loja |

---

## Plataforma & auth

| ID | Título | Status | Prioridade | Notas |
|----|--------|--------|------------|-------|
| BL-030 | Login Apple | ideia | P4 | Após Google estável |
| BL-031 | Login Microsoft | ideia | P4 | Times remotos |
| BL-032 | Co-organizador do evento | ideia | P4 | Fora do CanCanCan atual |
| BL-033 | Merge manual de contas (e-mails diferentes) | ideia | P4 | Suporte humano |

---

## Aquisição & conteúdo

| ID | Título | Status | Prioridade | Notas |
|----|--------|--------|------------|-------|
| BL-040 | Blog/CMS na landing | ideia | P4 | i18n estático basta na v1 |
| BL-041 | Social proof (contador eventos) | ideia | P3 | Dados agregados, LGPD |

---

## Monetização & premium

| ID | Título | Status | Prioridade | Destino / notas |
|----|--------|--------|------------|-----------------|
| BL-051 | Features premium (ADR 0002) | planejado | P2 | [12](./12-stripe-billing/README.md) — freemium por quantidade de eventos |
| BL-050 | Analytics de receita afiliados | ideia | P4 | [99 § Fase 6](./99-future-enhancements.md) |

---

## Promover item do backlog

1. Validar com produto (alinhado à [filosofia](../guidelines/product-philosophy.md)?)
2. ADR se houver decisão arquitetural
3. Criar épico `NN-` ou sub-plano `NNx-` (copiar [TEMPLATE.md](./TEMPLATE.md))
4. Atualizar [README.md](./README.md) e status do `BL-###` aqui

---

## Legenda de prioridade

| Prioridade | Significado |
|------------|-------------|
| P1 | Bloqueia ou protege produção |
| P2 | Próximo ciclo de produto pós-MVP |
| P3 | Valor claro, pode esperar validação |
| P4 | Exploratório / longo prazo |
