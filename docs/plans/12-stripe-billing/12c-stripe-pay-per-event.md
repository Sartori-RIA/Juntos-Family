# Sub-plano 12c — Checkout avulso (R$ 10 / evento)

**Nº:** 12c  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [12a](./12a-freemium-entitlements.md), [12b](./12b-event-creation-paywall.md)  
**Branch:** `feature/stripe-billing`

Pagamento único via Stripe Checkout para liberar a criação de **um** evento.

---

## Objetivo

Organizador no paywall clica "Pagar R$ 10" → Stripe Checkout → webhook confirma → usuário redirecionado para `events#new` com crédito consumível.

---

## Stripe (test mode primeiro)

- [ ] Produto/Price no Dashboard: `event_single_brl` — **R$ 10,00** one-time
- [ ] Env: `STRIPE_SECRET_KEY`, `STRIPE_PUBLISHABLE_KEY`, `STRIPE_WEBHOOK_SECRET`, `STRIPE_PRICE_EVENT_SINGLE_ID`
- [ ] `Billing::StripeCustomer.find_or_create_for(user)` — persiste `stripe_customer_id`

---

## Fluxo Checkout

- [ ] `Billing::Checkout::SingleEvent` — cria Session `mode: payment`
  - `success_url` → `/events/new?checkout=success`
  - `cancel_url` → `/billing/upgrade?checkout=canceled`
  - `client_reference_id` ou metadata: `user_id`, `purpose: single_event`
  - `allow_promotion_codes: true`; `discounts` se promo válido ([12f](./12f-coupons-admin.md))
- [ ] Controller `Billing::CheckoutsController#create` — POST inicia session, redirect externo

---

## Webhook

- [ ] `POST /webhooks/stripe` — verificar assinatura Stripe
- [ ] `checkout.session.completed` (payment) → conceder 1 crédito ou flag `pending_event_creation`
- [ ] Idempotência por `stripe_event_id` (tabela `stripe_webhook_events` ou similar)
- [ ] Job assíncrono para processar webhook (Solid Queue)

---

## Consumo do crédito

- [ ] Na criação bem-sucedida do evento: decrementar crédito / marcar pagamento como `consumed`
- [ ] Se usuário abandona `events#new` após pagar: crédito permanece até usar (não expira na v1)

---

## Testes

- [ ] Service spec com Stripe mock (`stripe-ruby-mock` ou stubs)
- [ ] Request spec webhook com payload fixture
- [ ] Request spec fluxo feliz checkout → create event

**Aceite:** pagamento test mode libera exatamente uma criação de evento.
