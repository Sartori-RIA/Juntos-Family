# Sub-plano 12a — Entitlements freemium + modelo de dados

**Nº:** 12a  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** em progresso _(fundação anti-abuso na branch 06; Stripe pendente)_  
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

- [x] `Users::EventEntitlement` (`app/services/users/event_entitlement.rb`)
  - [x] `FREE_EVENT_LIMIT = 3`
  - [x] `can_create_event?` / `at_limit?` / `remaining_slots` / `active_event_count`
  - [ ] `block_reason` → `:subscription_required` | `:payment_required` | nil _(12b)_
  - [ ] `tier` → `:free` | `:subscriber` | `:pay_per_use` _(12d)_
- [x] Bypass para `user.admin?`
- [x] `EVENT_LIMIT_DISABLED=1` — desliga limite em dev local (`.env.example`)
- [ ] Respeitar `BILLING_ENABLED` — paywall Stripe; hoje limite ativo por **eventos ativos** (apagar libera vaga; ver nota abaixo)
- [x] Integração: validação em `Event`, `Ability`, `EventsController`, banner em `events/index`

**Nota (MVP produção):** até o Stripe (12d), o limite usa **contagem de eventos ativos** (`user.events.count`) para anti-abuso pós-deploy. Na cobrança, evoluir para contador histórico `events_created_count` conforme ADR 0014.

---

## Migração / grandfather

- [ ] Data migration: `events_created_count = user.events.count` para usuários existentes
- [ ] Usuários com count > 3: **não** bloquear eventos existentes; próxima criação exige pagamento/assinatura

---

## Integração com exclusão de conta

- [ ] Documentar contrato para [11 — DeleteAccount](../11-account-deletion/11a-deletion-policy-and-service.md): cancelar subscription Stripe antes de destroy (implementação em 12d)

---

## Testes

- [x] Service specs: limite 3 ativos, apagar libera vaga, `EVENT_LIMIT_DISABLED`, admin bypass
- [x] Request/ability specs: bloqueio em `new`/`create`, banner na lista
- [ ] Contador histórico não decrementa, subscriber ilimitado _(12d)_

**Aceite:** serviço puro testável sem chamadas HTTP Stripe.
