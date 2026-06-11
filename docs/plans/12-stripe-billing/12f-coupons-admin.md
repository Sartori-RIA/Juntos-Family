# Sub-plano 12f — Cupons e presentes (Stripe + admin)

**Nº:** 12f  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [12c](./12c-stripe-pay-per-event.md), [12d](./12d-stripe-subscription.md), [07 — Admin](../07-admin-analytics-dashboard/README.md)  
**Branch:** `feature/stripe-billing`

Cupons de desconto e assinatura de presente — criados pelo **painel admin** e aplicados no **Checkout** (campo promo code) ou via link com código pré-preenchido.

---

## Objetivo

Organizador da plataforma (você) pode:

1. **Desconto** — % ou valor fixo em evento avulso ou assinatura anual
2. **Presente** — cupom 100% (ou valor fixo = preço) para **1 ano ilimitado** sem o destinatário pagar
3. **Campanha** — código compartilhável (ex.: `NATAL2026`) com limite de usos e validade

---

## Decisões de produto

| Decisão | Escolha |
|---------|---------|
| Fonte de verdade | **Stripe Coupons + Promotion Codes** — app espelha metadados para admin |
| Onde aplicar | Stripe Checkout com `allow_promotion_codes: true` + campo opcional no paywall ([12b](./12b-event-creation-paywall.md)) |
| Presente 100% anual | Coupon `percent_off: 100`, `duration: once`, restrito ao Price anual — **1 redemption** por promotion code |
| Desconto parcial | `percent_off` ou `amount_off` (BRL); `duration: once` (avulso) ou `once` na primeira fatura anual |
| Quem cria | **Admin** no painel — não self-service para usuários finais na v1 |
| Sincronização | Admin cria → API Stripe → persiste `billing_promotion_codes` local (auditoria + listagem) |
| Revogação | Desativar promotion code no Stripe + flag local `active: false` |
| Abuso | `max_redemptions`, `redeem_by`, rate limit no checkout ([Rack::Attack](../../AGENTS.md)) |

---

## Modelo local (espelho)

| Tabela / campo | Uso |
|----------------|-----|
| `billing_promotion_codes` | `stripe_promotion_code_id`, `code`, `coupon_type` (`percent` / `amount` / `gift_annual`), `percent_off`, `amount_off_cents`, `max_redemptions`, `times_redeemed`, `redeem_by`, `active`, `created_by_admin_id`, `note` (motivo: “presente Maria”) |

Opcional: `billing_coupon_redemptions` — `user_id`, `promotion_code_id`, `stripe_checkout_session_id`, `redeemed_at`.

---

## Painel admin

Rota sob namespace existente `admin/` ([07a](../07-admin-analytics-dashboard/07a-admin-foundation.md)):

- [ ] `GET /admin/billing/promotion_codes` — listagem (código, tipo, usos, validade, ativo)
- [ ] `GET /admin/billing/promotion_codes/new` — formulário
- [ ] `POST /admin/billing/promotion_codes` — cria Coupon + Promotion Code no Stripe
- [ ] `PATCH .../toggle` — ativar/desativar

**Formulário admin (campos):**

| Campo | Uso |
|-------|-----|
| Código | Texto amigável (uppercase, sem espaços) — ou gerar automático `JUNTOS-XXXX` |
| Tipo | Desconto % · Desconto R$ · Presente anual (100%) |
| Valor | % ou centavos BRL conforme tipo |
| Aplica a | Evento avulso · Assinatura anual · Ambos |
| Máx. usos | Número ou ilimitado |
| Válido até | Data opcional |
| Nota interna | Texto livre (ex.: “presente para João”) |

- [ ] CanCanCan: só `admin?`
- [ ] i18n `config/locales/views/admin/billing/`
- [ ] Link no menu admin: “Cupons”

---

## Fluxo presente (assinatura grátis 1 ano)

1. Admin cria promotion code tipo **presente anual** (100% off, 1 uso, restrito ao price anual)
2. Admin copia código ou gera link: `/billing/upgrade?promo=NATAL-PRESENTE` (logado)
3. Destinatário aplica no Checkout → assinatura anual ativa sem cobrança na 1ª fatura
4. Renovação após 12 meses: cobrança normal **ou** cupom `duration: repeating` — **v1: `once`** (só primeiro ano grátis; renovação R$ 100 se não cancelar)

Documentar expectativa no admin ao criar presente.

---

## Integração Checkout ([12c](./12c-stripe-pay-per-event.md), [12d](./12d-stripe-subscription.md))

- [ ] `allow_promotion_codes: true` nas Sessions
- [ ] Passar `discounts: [{ promotion_code: ... }]` quando URL traz `?promo=`
- [ ] Validar código ativo e aplicável ao `price_id` antes de criar session
- [ ] Mensagem de erro i18n se código inválido/expirado/esgotado

---

## Webhooks

- [ ] `customer.discount.created` / `checkout.session.completed` — incrementar `times_redeemed` local
- [ ] Idempotência com demais eventos Stripe

---

## Testes

- [ ] Service spec: `Admin::Billing::CreatePromotionCode` com Stripe mock
- [ ] Request spec: admin CRUD + não-admin 403
- [ ] Request spec: checkout com promo válido aplica desconto (fixture)

**Aceite:** admin cria cupom sem abrir Stripe Dashboard; usuário aplica no paywall; presente anual de 1 uso funciona em test mode.

---

## Fora de escopo (12f v1)

- Usuário final criar cupom
- Programa de indicação (referral)
- Cupom empilhável
- Export CSV de redemptions (admin vê listagem simples)
