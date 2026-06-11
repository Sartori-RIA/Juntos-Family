# Sub-plano 12a — Entitlements freemium + modelo de dados

**Nº:** 12a  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md)  
**Branch:** `feature/stripe-billing`

Fundação de domínio: quantos eventos o usuário pode criar, sem falar ainda com API Stripe.

---

## Objetivo

Persistir estado de cobrança e expor API de domínio (`Users::EventEntitlement` ou similar) que responde: *pode criar evento?*, *motivo do bloqueio*, *tier atual*.

---

## ADR 0014 (pré-requisito)

- [x] [ADR 0014](../../adr/0014-stripe-freemium-billing.md) — modelo 3 grátis + R$ 10/evento + R$ 100/ano; cupons admin; landing pricing; gem Stripe; grandfather
- [x] `docs/adr/README.md` e `docs/README.md` atualizados

---

## Modelo de dados (proposta)

| Tabela / coluna | Uso |
|-----------------|-----|
| `users.events_created_count` | Contador monotônico (incrementa em `Event` after_create) |
| `users.stripe_customer_id` | ID cliente Stripe (nullable) |
| `users.billing_subscription_status` | Enum: `none`, `active`, `past_due`, `canceled` (ou tabela `subscriptions`) |
| `event_creation_credits` _(opcional)_ | Créditos de evento comprados avulso não usados — 1 linha = 1 slot; consumido na criação |

Alternativa: tabela `billing_subscriptions` + `billing_payments` para auditoria — preferível se admin precisar histórico.

---

## Serviço de domínio

- [ ] `Users::EventEntitlement` (ou `Billing::Entitlement`)
  - `FREE_EVENT_LIMIT = 3`
  - `can_create_event?(user)` → boolean
  - `block_reason(user)` → `:subscription_required` | `:payment_required` | nil
  - `tier(user)` → `:free` | `:subscriber` | `:pay_per_use`
- [ ] Respeitar `BILLING_ENABLED` — quando false, sempre `can_create_event?` true
- [ ] Bypass para `user.admin?`

---

## Migração / grandfather

- [ ] Data migration: `events_created_count = user.events.count` para usuários existentes
- [ ] Usuários com count > 3: **não** bloquear eventos existentes; próxima criação exige pagamento/assinatura

---

## Integração com exclusão de conta

- [ ] Documentar contrato para [11 — DeleteAccount](../11-account-deletion/11a-deletion-policy-and-service.md): cancelar subscription Stripe antes de destroy (implementação em 12d)

---

## Testes

- [ ] Model/service specs: limite 3, contador não decrementa, subscriber ilimitado, flag desligada, admin bypass

**Aceite:** serviço puro testável sem chamadas HTTP Stripe.
