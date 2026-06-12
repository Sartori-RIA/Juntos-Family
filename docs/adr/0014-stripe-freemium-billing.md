# ADR 0014 — Cobrança Stripe (freemium por eventos)

## Status

Aceito

## Contexto

O [ADR 0007](0007-free-during-validation.md) manteve o produto 100% gratuito durante a validação do MVP. Com épicos 01–11 entregues, a plataforma precisa de receita direta que **não degrade** a experiência social nem confunda usuários com afiliados ([ADR 0002](0002-hybrid-revenue-model.md)).

Requisitos de produto (stakeholder):

| Tier | Regra |
|------|-------|
| Grátis | Até **3 eventos** criados por organizador |
| Avulso | **R$ 10** por evento (4º em diante) |
| Anual | **R$ 100/ano** — eventos ilimitados no período |

Requisitos adicionais:

- **Transparência:** seção de planos na [landing](../plans/03-landing-google-meet.md) antes do cadastro
- **Cupons:** descontos e assinatura de presente, criados pelo [painel admin](../plans/07-admin-analytics-dashboard/README.md)
- **LGPD:** cancelar assinatura Stripe na [exclusão de conta](../plans/11-account-deletion/README.md)
- **Rollout gradual:** ligar cobrança sem bloquear desenvolvimento local

O [plano 12](../plans/12-stripe-billing/README.md) detalha implementação em sub-planos 12a–12f.

## Decisão

### 1. Modelo comercial

- Cobrança por **quantidade de eventos criados** pelo organizador — **não** por participante, sorteio ou feature do evento
- Funcionalidades (sorteio, wishlist, convites, Meet) **idênticas** em todos os tiers
- Moeda **BRL**; preços fixos: R$ 10 (one-time) e R$ 100/ano (subscription)
- Plano **mensal** fora de escopo v1; apenas ciclo anual

### 2. Entitlements (domínio)

- Contador `users.events_created_count` — incrementa em `Event` `after_create` quando `user_id` é o organizador; **não decrementa** ao apagar evento
- Limite gratuito: `FREE_EVENT_LIMIT = 3`
- **Grandfather:** na migração, `events_created_count = events.count` por usuário; quem já tem eventos existentes não perde acesso — cobrança só na **próxima** criação após `BILLING_ENABLED=1`
- Assinatura Stripe **ativa** → criação ilimitada
- Crédito de evento avulso → +1 criação após `checkout.session.completed` (payment)
- Serviço `Billing::Entitlement` (ou `Users::EventEntitlement`) centraliza regras
- Contas `admin?` isentas de cobrança

### 3. Stripe (infraestrutura)

- Gateway: **Stripe Checkout** (hosted) — `mode: payment` (avulso) e `mode: subscription` (anual)
- Gem oficial **`stripe`**; serviços Rails finos em `app/services/billing/` — **sem** gem `pay` na v1 (menos abstração, controle explícito de webhooks)
- `users.stripe_customer_id` — criado sob demanda antes do primeiro checkout
- Prices no Dashboard Stripe (test + live): `STRIPE_PRICE_EVENT_SINGLE_ID`, `STRIPE_PRICE_SUBSCRIPTION_YEARLY_ID`
- **Customer Portal** para gerenciar assinatura e cartão
- Webhook `POST /webhooks/stripe` — verificação de assinatura obrigatória; processamento em job; tabela de idempotência por `stripe_event_id`

### 4. Feature flags (env)

| Variável | Default | Efeito |
|----------|---------|--------|
| `BILLING_ENABLED` | `0` | `0` → sem paywall, entitlement sempre permite |
| `SHOW_PRICING_ON_LANDING` | `0` | `1` → exibe seção #planos na landing mesmo com billing desligado |

### 5. Landing — seção de planos

- Partial `landing/_pricing.html.erb` — três colunas (grátis / avulso / anual)
- Visível quando `BILLING_ENABLED=1` **ou** `SHOW_PRICING_ON_LANDING=1`
- CTAs anônimos → cadastro; checkout **não** na landing sem sessão autenticada
- Âncora `#planos`; i18n em `config/locales/views/landing/`
- Tom alinhado a [monetization-ux.md](../guidelines/monetization-ux.md) — informativo, sem urgência falsa

### 6. Paywall e Minha conta

- Bloqueio em `EventsController#create` (e `new` com redirect) quando entitlement negado
- Tela `billing/upgrade` com opções R$ 10 vs R$ 100/ano + campo cupom + suporte `?promo=CODE`
- Minha conta: tier, contador “X de 3”, validade da assinatura, link ao portal Stripe

### 7. Cupons e presentes (admin)

- Fonte de verdade: **Stripe Coupons + Promotion Codes**
- Espelho local `billing_promotion_codes` para listagem e auditoria no admin
- CRUD em `admin/billing/promotion_codes` — somente `admin?`
- Tipos v1: desconto %, desconto valor fixo (BRL), **presente anual** (100% off, `max_redemptions: 1`, `duration: once`)
- Checkout: `allow_promotion_codes: true`; pré-aplicar via `discounts` quando `?promo=` válido
- Presente: primeiro ano grátis; renovação ao fim de 12 meses cobra R$ 100 se usuário não cancelou no portal

### 8. Lifecycle e exclusão

- Webhooks mínimos: `checkout.session.completed`, `customer.subscription.*`, `invoice.payment_failed`
- `Users::DeleteAccount` cancela subscription Stripe ativa antes do `destroy` do usuário
- Reembolsos: suporte manual via Stripe Dashboard na v1

### 9. Ativação pós-validação

Billing só entra em produção quando stakeholder desligar fase 1 do [ADR 0007](0007-free-during-validation.md) — critérios de validação permanecem TBD; implementação pode ser mergeada com `BILLING_ENABLED=0`.

## Consequências

### Positivas

- Receita previsível alinhada a organizadores frequentes (break-even anual ≈ 10 eventos avulsos)
- Stripe Checkout reduz escopo PCI no monolith Rails
- Feature flag permite deploy seguro e preview de preços na landing
- Cupons admin cobrem presentes e campanhas sem alterar código
- Limite por eventos criados é simples de explicar e auditar

### Negativas

- Contador monotônico pode frustrar quem apaga eventos de teste — aceito anti-abuso
- Dois fluxos de pagamento (avulso + assinatura) + cupons aumentam superfície de testes
- Dependência de Stripe Brasil (conta, webhooks, impostos/NF fora do app — ver [ADR 0015](0015-adaflow-invoicing.md))
- Sincronização webhook ↔ estado local exige idempotência e monitoramento (Sentry)
- Afiliados ([ADR 0001](0001-affiliate-monetization-strategy.md)) permanecem épico separado — dois temas de receita para comunicar

## Alternativas consideradas

| Alternativa | Motivo de rejeição |
|-------------|-------------------|
| Gem `pay` (Jumpstart) | Abstração útil mas opaca para cupons + crédito avulso custom |
| Cobrança por participante | Complexo de explicar; penaliza eventos grandes casuais |
| Assinatura mensal | Stakeholder escolheu anual R$ 100 |
| Cupons só no Stripe Dashboard | Sem fluxo de presente operável pelo admin do produto |
| Paywall na landing sem login | Sessões Checkout órfãs; pior conversão |
| Decrementar contador ao apagar evento | Abuso trivial (criar/apagar em loop) |
| Features “premium” distintas por tier | Escopo v1 é só limite de quantidade — alinha ADR 0002 sem confundir com afiliados |

## Referências

- [Plano 12 — Stripe billing](../plans/12-stripe-billing/README.md)
- [ADR 0002 — Modelo híbrido](0002-hybrid-revenue-model.md)
- [ADR 0007 — Gratuito na validação](0007-free-during-validation.md)
- [ADR 0013 — Admin analytics](0013-admin-analytics-policy.md)
- [UX de monetização](../guidelines/monetization-ux.md)
- [Deploy Railway](../guidelines/deploy-railway.md)
- [Stripe Checkout](https://stripe.com/docs/payments/checkout) · [Billing](https://stripe.com/docs/billing) · [Promotion codes](https://stripe.com/docs/billing/subscriptions/promotion-codes)
