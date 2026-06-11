# Planos — Juntos Family

Índice de planos de implementação. Cada documento é autocontido: objetivo, fases, checkboxes e critérios de aceite.

**Assistentes de IA:** ler [AGENTS.md](../../AGENTS.md) e o plano/sub-plano ativo antes de codificar.  
**Backlog acionável:** [99-backlog.md](./99-backlog.md)  
**Novo plano:** copiar [TEMPLATE.md](./TEMPLATE.md)

**Workflow:** atualizar status e checkboxes **no mesmo PR** — [git-workflow.md](../guidelines/git-workflow.md#rastreamento-de-planos)

## Convenção de arquivos

| Padrão | Exemplo | Uso |
|--------|---------|-----|
| `NN-slug/` | `04-google-account-linking/` | **Épico com sub-planos** — `README.md` = índice do épico |
| `NN-slug.md` | `01-mvp-product.md` | **Plano único** (sem sub-pasta) |
| `NNx-slug.md` | `04a-google-link-my-account.md` | **Sub-plano** — dentro da pasta do épico |
| `99-backlog.md` | — | Fila priorizada (`BL-###`) |
| `99-future-enhancements.md` | — | Roadmap temático |
| Raiz `README.md`, `TEMPLATE.md` | — | Meta-documentação |

**Regra:** épico = pasta + `README.md`; sub-planos = arquivos na mesma pasta. Planos simples (01, 03, 08) ficam na raiz de `docs/plans/`.

```
docs/plans/
├── README.md
├── 01-mvp-product.md
├── 02-cancancan-authorization/
├── 03-landing-google-meet.md
├── 04-google-account-linking/
├── 05-google-meet-calendar-api/
├── 06-post-draw-rsvp-wishlist-notifications/
├── 07-admin-analytics-dashboard/
├── 08-wishlist-affiliate-mvp.md
├── 09-wishlist-flexibility/
├── 10-email-templates.md
├── 11-account-deletion/
├── 12-stripe-billing/
├── 99-backlog.md
└── 99-future-enhancements.md
```

## Épicos e sub-planos

### 01–03 — Fundação (completo)

| Nº | Plano | Status |
|----|-------|--------|
| 01 | [MVP Produto](./01-mvp-product.md) | completo |
| 02 | [CanCanCan](./02-cancancan-authorization/README.md) | completo |
| ↳ 02e | [Hardening](./02-cancancan-authorization/02e-authorization-hardening.md) | completo |
| 03 | [Landing + Google + Meet manual](./03-landing-google-meet.md) | completo |

### 04 — Vinculação Google (completo)

| Nº | Sub-plano | Status |
|----|-----------|--------|
| 04 | [Épico](./04-google-account-linking/README.md) | completo |
| 04a | [Vincular em Minha conta](./04-google-account-linking/04a-google-link-my-account.md) | completo |
| 04b | [Desvincular](./04-google-account-linking/04b-google-unlink.md) | completo |
| 04c | [Fluxo login](./04-google-account-linking/04c-google-link-login-flow.md) | completo |
| 04d | [Copy onboarding](./04-google-account-linking/04d-google-link-onboarding-copy.md) | completo |

### 05 — Meet Calendar API (completo)

| Nº | Sub-plano | Status |
|----|-----------|--------|
| 05 | [Épico](./05-google-meet-calendar-api/README.md) | completo |
| 05a | [ADR + tokens](./05-google-meet-calendar-api/05a-calendar-tokens-adr.md) | completo |
| 05b | [OAuth Calendar](./05-google-meet-calendar-api/05b-calendar-oauth.md) | completo |
| 05c | [Criar Meet](./05-google-meet-calendar-api/05c-meet-create-on-event.md) | completo |
| 05d | [Ciclo de vida](./05-google-meet-calendar-api/05d-meet-calendar-lifecycle.md) | completo |

### 06 — Pós-sorteio (completo)

| Nº | Sub-plano | Status |
|----|-----------|--------|
| 06 | [Épico](./06-post-draw-rsvp-wishlist-notifications/README.md) | completo |
| 06a | [E-mail wishlist](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) | completo |
| 06b | [Alertas RSVP](./06-post-draw-rsvp-wishlist-notifications/06b-rsvp-decline-alerts.md) | completo |
| 06c | [UI resorteio](./06-post-draw-rsvp-wishlist-notifications/06c-draw-reassignment-ui.md) | completo |

### 07 — Admin analytics (completo)

| Nº | Sub-plano | Status |
|----|-----------|--------|
| 07 | [Épico](./07-admin-analytics-dashboard/README.md) | completo |
| 07a | [Fundação](./07-admin-analytics-dashboard/07a-admin-foundation.md) | completo |
| 07b | [Event log](./07-admin-analytics-dashboard/07b-platform-events-aggregates.md) | completo |
| 07c | [Geografia](./07-admin-analytics-dashboard/07c-admin-geography.md) | completo |
| 07d | [Tráfego](./07-admin-analytics-dashboard/07d-admin-traffic.md) | completo |
| 07e | [Export/alertas](./07-admin-analytics-dashboard/07e-admin-ops-exports.md) | completo |

### 08–12

| Nº | Plano | Status |
|----|-------|--------|
| 08 | [Wishlist afiliados](./08-wishlist-affiliate-mvp.md) | aguardando |
| 09 | [Wishlist flexível + teto](./09-wishlist-flexibility/README.md) | completo |
| ↳ 09a | [URL opcional / loja física](./09-wishlist-flexibility/09a-optional-url-store-items.md) | completo |
| ↳ 09b | [Teto por presente](./09-wishlist-flexibility/09b-event-gift-budget-cap.md) | completo |
| 10 | [Template de e-mail](./10-email-templates.md) | completo _(falta smoke manual staging)_ |
| 11 | [Exclusão de conta](./11-account-deletion/README.md) | completo |
| ↳ 11a | [Política de cascata + serviço](./11-account-deletion/11a-deletion-policy-and-service.md) | completo |
| ↳ 11b | [UI Minha conta](./11-account-deletion/11b-delete-account-ui.md) | completo |
| 12 | [Cobrança Stripe](./12-stripe-billing/README.md) | em progresso |
| ↳ 12a | [Entitlements freemium](./12-stripe-billing/12a-freemium-entitlements.md) | em progresso |
| ↳ 12b | [Paywall criação evento](./12-stripe-billing/12b-event-creation-paywall.md) | em progresso _(limite UX; paywall Stripe pendente)_ |
| ↳ 12c | [Checkout R$ 10 / evento](./12-stripe-billing/12c-stripe-pay-per-event.md) | aguardando |
| ↳ 12d | [Assinatura anual R$ 100 + webhooks](./12-stripe-billing/12d-stripe-subscription.md) | aguardando |
| ↳ 12e | [Planos na landing](./12-stripe-billing/12e-landing-pricing.md) | aguardando |
| ↳ 12f | [Cupons e presentes (admin)](./12-stripe-billing/12f-coupons-admin.md) | aguardando |

### 99

| Nº | Plano | Status |
|----|-------|--------|
| 99 | [Backlog](./99-backlog.md) · [Roadmap](./99-future-enhancements.md) | índice |

## Ordem sugerida (épicos)

| Nº | Prioridade | Depende de |
|----|------------|------------|
| 06 | P2 | 01 _(completo)_ |
| 10 | P2 | 01 _(código entregue)_ |
| 12 | P2 | 01, 03, 07, 11, deploy, ADR 0014 |
| 08 | P3 | 01, validação |
| 09 | P1 | 01 _(completo)_ |

**Próximo produto:** 12 (Stripe) ou 08 (afiliados)

**Operacional (fora de plano):** deploy Railway ou Kamal — [deploy-railway.md](../guidelines/deploy-railway.md) · [AGENTS.md](../../AGENTS.md#deploy)

## Valores de status

| Status | Significado |
|--------|-------------|
| **aguardando** | Não iniciado ou bloqueado |
| **em progresso** | Implementação ativa |
| **completo** | Escopo entregue |

Checkboxes: `[ ]` aguardando · `[~]` em progresso · `[x]` completo
