# Sub-plano 12b — Paywall na criação de evento

**Nº:** 12b  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [12a](./12a-freemium-entitlements.md)  
**Branch:** `feature/stripe-billing`

UX e autorização quando o organizador atinge o limite gratuito.

---

## Objetivo

Bloquear criação do 4º+ evento com mensagem clara e CTAs para **pagar R$ 10** ou **assinar plano anual (R$ 100/ano)** — sem tom agressivo ([monetization-ux.md](../../guidelines/monetization-ux.md)).

---

## Pontos de integração

| Onde | Comportamento |
|------|---------------|
| `EventsController#new` / `#create` | [x] early return + entitlement _(paywall Stripe em 12b)_ |
| Dashboard / lista de eventos | [x] Banner quando 3/3 eventos ativos _(contador 2/3 em 12b)_ |
| Botão "Novo evento" | [x] Desabilitado no limite _(link paywall em 12b)_ |
| Landing / pricing | Seção na landing — ver [12e](./12e-landing-pricing.md) |

---

## UI paywall

- [ ] View `billing/upgrade` ou modal Turbo — explica limite, mostra opções:
  - **R$ 10** — este evento
  - **R$ 100/ano** — eventos ilimitados no período
- [ ] Campo **código promocional** (opcional) — repassado ao Checkout; ver [12f](./12f-coupons-admin.md)
- [ ] Suporte a `?promo=CODE` na URL (deep link de presente)
- [ ] Copy i18n `config/locales/views/billing/` (pt-BR, en, es)
- [ ] Contador visível em Minha conta: "X de 3 eventos gratuitos usados"
- [ ] Assinante ativo: badge "Plano ilimitado" + link portal Stripe (12d)

---

## CanCanCan

- [x] Ability `:create, Event` condicionada a `Users::EventEntitlement` (+ specs)

---

## Testes

- [ ] Request spec: 4º evento sem pagamento → redirect paywall
- [ ] Request spec: com `BILLING_ENABLED=0` → cria normalmente
- [ ] Request spec: subscriber cria N eventos

**Aceite:** usuário entende o porquê do bloqueio e tem dois caminhos de upgrade explícitos.
