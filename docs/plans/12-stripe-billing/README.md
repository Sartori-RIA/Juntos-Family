# Plano 12 — Cobrança Stripe (freemium + pay-per-event) _(épico)_

**Nº:** 12  
**Arquivo:** `12-stripe-billing/README.md`  
**Status:** em progresso _(12a fundação anti-abuso; Stripe pendente)_  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md), [03 — Landing](../03-landing-google-meet.md), [07 — Admin](../07-admin-analytics-dashboard/README.md), [11 — Exclusão de conta](../11-account-deletion/README.md), deploy em produção  
**Branch:** `feature/stripe-billing`  
**Backlog:** [BL-057](../99-backlog.md), [BL-051](../99-backlog.md)

Monetização via **Stripe** após fase de validação ([ADR 0007](../../adr/0007-free-during-validation.md)): tier gratuito com limite de eventos; cobrança avulsa por evento ou assinatura **anual** para eventos ilimitados; **planos na landing** e **cupons** via admin.

Complementa (não substitui) [08 — Afiliados](../08-wishlist-affiliate-mvp.md) e [ADR 0002](../../adr/0002-hybrid-revenue-model.md).

---

## Modelo de negócio

| Tier | Regra | Preço |
|------|-------|-------|
| **Grátis** | Até **3 eventos** criados por conta (organizador) | R$ 0 |
| **Avulso** | 4º evento em diante (sem assinatura ativa) | **R$ 10** por evento (pagamento único) |
| **Assinatura anual** | Eventos **ilimitados** enquanto assinatura ativa (12 meses) | **R$ 100** / ano |

Funcionalidades do evento (sorteio, wishlist, convites, Meet) permanecem as mesmas em todos os tiers — a cobrança limita **quantidade de eventos criados**, não “degrada” features.

**Cupons:** descontos parciais ou assinatura anual de presente (100% off, 1 uso) — [12f](./12f-coupons-admin.md).

---

## Comportamento hoje (MVP)

| Situação | Hoje |
|----------|------|
| Criar evento | Máx. **3 eventos ativos** por organizador (`Users::EventEntitlement`); excluir libera vaga; admin isento; `EVENT_LIMIT_DISABLED=1` só em dev |
| Pagamento | Inexistente |
| Stripe | Não integrado |
| Landing | Sem seção de preços |
| Cupons | Inexistentes |

---

## Decisões de produto (fechar antes de codar)

| Decisão | Escolha proposta |
|---------|------------------|
| O que conta no limite | Eventos em que o usuário é **organizador** (`events.user_id`) |
| Contagem dos 3 grátis | **Total histórico** — incrementa na criação; **não** decrementa ao apagar evento (evita abuso) |
| Usuários existentes | **Grandfather:** quem já tem >3 eventos mantém acesso; cobrança só no **próximo** evento criado após ligar billing |
| Assinatura ativa | Ignora limite e pay-per-event — criação liberada |
| Evento pago avulso | Libera **1** criação de evento após checkout confirmado (webhook) |
| Moeda | **BRL** (`brl`) — Stripe Brasil |
| Gateway | **Stripe Checkout** (hosted) — PCI mínimo no app |
| Assinatura | **Stripe Billing** — `subscription` anual (`interval: year`) + portal do cliente |
| Preço anual | **R$ 100,00** / ano — equivale a 10 eventos avulsos |
| Renovação | Automática ao fim do período (cancelável no portal); sem trial na v1 |
| Landing | Seção **#planos** com 3 colunas — [12e](./12e-landing-pricing.md) |
| Cupons | Stripe Promotion Codes; CRUD no **admin**; campo no Checkout — [12f](./12f-coupons-admin.md) |
| Presente | Cupom 100% no price anual, `max_redemptions: 1`, duração `once` (1º ano grátis) |
| NFS-e | **Adaflow API** após pagamento Stripe — [12g](./12g-adaflow-invoicing.md) · [ADR 0015](../../adr/0015-adaflow-invoicing.md) |
| Feature flag | `BILLING_ENABLED` (env) — desligado em dev/validação; `SHOW_PRICING_ON_LANDING=1` para preview |
| Admin ops | Contas `admin?` **isentas** de cobrança; podem **criar cupons** |
| ADR | [ADR 0014](../../adr/0014-stripe-freemium-billing.md) — aceito |

---

## Fora de escopo (épico v1)

- Plano mensal (só anual na v1)
- Cupons criados por usuários finais (só admin)
- Programa de indicação / referral
- Cobrança por participante ou por sorteio
- Múltiplos planos de assinatura (Pro / Team)
- Apple/Google IAP (app nativo futuro)
- Reembolso automático na UI (via suporte / Stripe Dashboard na v1)
- Afiliados wishlist ([08](../08-wishlist-affiliate-mvp.md)) — épico separado

---

## Sub-planos

| Nº | Entrega | Prioridade | Status |
|----|---------|------------|--------|
| [12a](./12a-freemium-entitlements.md) | ADR 0014 + modelo de dados + regras de entitlement | P2 | aguardando |
| [12b](./12b-event-creation-paywall.md) | Gate na criação + UX upgrade + campo cupom | P2 | aguardando |
| [12c](./12c-stripe-pay-per-event.md) | Checkout avulso R$ 10 / evento + promo codes | P2 | aguardando |
| [12d](./12d-stripe-subscription.md) | Assinatura anual R$ 100 + portal + webhooks | P2 | aguardando |
| [12e](./12e-landing-pricing.md) | Seção de planos na landing | P2 | aguardando |
| [12f](./12f-coupons-admin.md) | Cupons / presentes — painel admin + Stripe | P2 | aguardando |
| [12g](./12g-adaflow-invoicing.md) | NFS-e via Adaflow API (pós-pagamento Stripe) | P2 | aguardando _(API)_ |

**Ordem sugerida:** 12a → 12e (pode paralelizar com 12b) → 12c + 12d → 12f (cupons após checkout base) → **12g** (quando credenciais Adaflow)

---

## Definição de pronto (épico mínimo)

- [x] ADR 0014 aceito
- [ ] Sub-planos 12a–12f completos
- [ ] `BILLING_ENABLED=0` por padrão; documentado em `.env.example` e deploy
- [ ] Landing exibe planos quando billing ou preview ativo ([12e](./12e-landing-pricing.md))
- [ ] Admin cria e desativa cupons; presente anual 1 uso em test mode ([12f](./12f-coupons-admin.md))
- [ ] Webhooks Stripe verificados (assinatura) + idempotência
- [ ] Exclusão de conta ([11](../11-account-deletion/README.md)) cancela assinatura Stripe antes do destroy
- [ ] i18n pt-BR, en, es — landing pricing, paywall, admin cupons, Minha conta
- [ ] Specs request/service nos fluxos críticos
- [ ] Smoke em Stripe **test mode** documentado no PR

---

## Referências

- [ADR 0014 — Stripe freemium](../../adr/0014-stripe-freemium-billing.md)
- [ADR 0002 — Modelo híbrido](../../adr/0002-hybrid-revenue-model.md)
- [ADR 0007 — Gratuito na validação](../../adr/0007-free-during-validation.md)
- [03 — Landing](../03-landing-google-meet.md) — `app/views/landing/show.html.erb`
- [07 — Admin](../07-admin-analytics-dashboard/README.md)
- [UX de monetização](../../guidelines/monetization-ux.md)
- [deploy-railway.md](../../guidelines/deploy-railway.md) — env vars produção
- Stripe: [Checkout](https://stripe.com/docs/payments/checkout), [Billing](https://stripe.com/docs/billing), [Coupons](https://stripe.com/docs/billing/subscriptions/coupons), [Promotion codes](https://stripe.com/docs/billing/subscriptions/promotion-codes), [Webhooks](https://stripe.com/docs/webhooks)
