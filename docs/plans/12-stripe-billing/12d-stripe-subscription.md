# Sub-plano 12d — Assinatura anual + portal + lifecycle

**Nº:** 12d  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [12a](./12a-freemium-entitlements.md), [12c](./12c-stripe-pay-per-event.md) _(customer Stripe compartilhado)_  
**Branch:** `feature/stripe-billing`

Plano **anual** (R$ 100/ano) com eventos ilimitados; portal do cliente; webhooks de ciclo de vida.

---

## Objetivo

Alternativa ao pay-per-event: assinatura recorrente **anual** que remove o limite de 3 eventos enquanto **ativa** (renova a cada 12 meses).

**Break-even:** 10 eventos avulsos × R$ 10 = R$ 100 — organizadores com mais de ~10 eventos/ano preferem o plano anual.

---

## Produto Stripe

- [ ] Price recorrente `subscription_unlimited_yearly_brl` — **R$ 100,00** / ano (`interval: year`)
- [ ] Env: `STRIPE_PRICE_SUBSCRIPTION_YEARLY_ID`
- [ ] Trial: **sem trial** na v1

---

## Checkout assinatura

- [ ] `Billing::Checkout::Subscription` — Session `mode: subscription`
- [ ] Mesmo customer Stripe de 12c
- [ ] `allow_promotion_codes: true`; presente anual via promo 100% ([12f](./12f-coupons-admin.md))
- [ ] Success → Minha conta com confirmação + data de renovação

---

## Webhooks (além de 12c)

| Evento Stripe | Ação |
|---------------|------|
| `customer.subscription.created` | `billing_subscription_status = active`; persistir `current_period_end` |
| `customer.subscription.updated` | Sync status (active, past_due, canceled) + renovação |
| `customer.subscription.deleted` | `canceled` — volta regra dos 3 grátis + paywall no 4º **novo** |
| `invoice.payment_failed` | `past_due` + e-mail opcional (fila) |

---

## Customer Portal

- [ ] Link em Minha conta → Stripe Customer Portal (cancelar, atualizar cartão, ver próxima cobrança)
- [ ] `Billing::PortalSession.create_for(user)`

---

## Minha conta

- [ ] Seção **Plano e cobrança**: tier atual, validade (“renova em DD/MM/AAAA”), botões assinar anual / gerenciar / pagar evento avulso
- [ ] Copy destaca: “R$ 100/ano — eventos ilimitados” vs “R$ 10 por evento”

---

## Exclusão de conta ([11](../11-account-deletion/README.md))

- [ ] `Users::DeleteAccount` — antes do destroy: `Stripe::Subscription.cancel` se ativa
- [ ] Spec: mock Stripe cancel chamado

---

## Admin ([07](../07-admin-analytics-dashboard/README.md))

- [ ] Métrica opcional: ARR, assinantes ativos, eventos pagos avulso — nice-to-have pós-v1

---

## Testes

- [ ] Webhook fixtures subscription lifecycle (criação, renovação anual, cancelamento)
- [ ] Entitlement: `active` → ilimitado; `canceled` após fim do período → limite 3 reaplica para **novos** eventos

**Aceite:** assinante anual cria eventos sem paywall durante o período pago; cancelamento ao fim do ciclo não apaga eventos existentes.
