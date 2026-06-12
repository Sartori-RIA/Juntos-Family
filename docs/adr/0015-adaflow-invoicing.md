# ADR 0015 — Emissão de NFS-e via Adaflow

## Status

Aceito _(implementação aguarda credenciais API)_

## Contexto

Com a cobrança Stripe ([ADR 0014](0014-stripe-freemium-billing.md)), o Juntos passará a receber pagamentos de organizadores (BRL). No Brasil, a **prestação de serviço** (SaaS) exige **NFS-e** alinhada ao faturamento — fora do escopo da Stripe.

A operação contábil/fiscal do produto será via **Adaflow** (contabilidade + emissor de notas). O acesso à **API Adaflow** será liberado em breve; até lá, emissão manual no app Adaflow permanece possível.

Requisitos:

- Emitir nota após pagamento confirmado (avulso e assinatura)
- Não bloquear checkout se a NF falhar (pagamento já ocorreu)
- Rastreabilidade: pagamento Stripe ↔ nota Adaflow
- LGPD: dados fiscais do tomador só quando necessário

## Decisão

### 1. Responsabilidades

| Sistema | Papel |
|---------|--------|
| **Stripe** | Cobrança (Checkout, assinatura, webhooks de pagamento) |
| **Adaflow** | NFS-e (e invoice internacional se aplicável) + conformidade contábil |
| **Juntos** | Orquestra: webhook Stripe → job → API Adaflow; persiste status local |

A Stripe **não** emite nota fiscal no Brasil. A Adaflow **não** substitui o gateway.

### 2. Integração

- Serviços Rails em `app/services/billing/invoicing/` (ou `fiscal/`)
- Job assíncrono após eventos de pagamento confirmado:
  - `checkout.session.completed` (pagamento avulso)
  - `invoice.paid` (renovação de assinatura anual)
- Idempotência por `stripe_payment_intent_id` ou `stripe_invoice_id` — uma NF por cobrança
- Falha na Adaflow: retry com backoff; alerta Sentry; **não** reverter entitlement Stripe

### 3. Dados do tomador

- Coletar **CPF ou CNPJ** (e demais campos exigidos pela API Adaflow) antes ou durante o checkout
- Preferência v1: formulário em `billing/upgrade` ou step pós-login em Minha conta, persistido em `users` (campos fiscais criptografados ou colunas dedicadas — definir no [12g](../plans/12-stripe-billing/12g-adaflow-invoicing.md))
- Sincronizar nome/e-mail com `User` + endereço se a API exigir

### 4. Escopo v1

- NFS-e de **serviço de software** (descrição padronizada i18n + valor da cobrança Stripe)
- Envio do PDF/link da nota por e-mail ao organizador (Adaflow ou app)
- Painel admin: listagem de notas pendentes / falhas (nice-to-have pós-v1)

Fora de v1:

- Cancelamento automático de NF (processo manual via Adaflow + suporte)
- NF retroativa
- Emissão antes do webhook de pagamento

### 5. Configuração

| Variável | Uso |
|----------|-----|
| `ADAFLOW_API_BASE_URL` | Base da API (documentação ao receber acesso) |
| `ADAFLOW_API_TOKEN` | Credencial — `.env` / secrets Railway; nunca commit |
| `INVOICING_ENABLED` | `0` default; `1` em produção quando API validada |

Implementação detalhada: [plano 12g](../plans/12-stripe-billing/12g-adaflow-invoicing.md).

### 6. Ordem de entrega

1. Stripe Checkout + webhooks ([12c](../plans/12-stripe-billing/12c-stripe-pay-per-event.md), [12d](../plans/12-stripe-billing/12d-stripe-subscription.md))
2. Adaflow API assim que credenciais disponíveis ([12g](../plans/12-stripe-billing/12g-adaflow-invoicing.md))
3. Entre 1 e 2: notas manuais no app Adaflow (operacional)

## Consequências

### Positivas

- Fiscal alinhado à contabilidade já contratada (Adaflow)
- Pagamento e NF desacoplados — falha fiscal não quebra produto
- API permite automação pós-escala (dezenas/centenas de notas/mês)

### Negativas

- API Adaflow é acesso **selecionado** — dependência de terceiro além da Stripe
- Campos fiscais do usuário aumentam fricção no paywall
- Assinatura anual pode exigir regra contábil específica (NF por renovação vs. recorrente) — validar com contador/Adaflow antes de automatizar

## Alternativas consideradas

| Alternativa | Motivo de rejeição |
|-------------|-------------------|
| Emissão manual só no app Adaflow | OK como fallback; não escala |
| NF via Stripe Tax / Invoicing | Não cobre NFS-e brasileira de serviço SaaS B2C |
| Outro emissor genérico (Focus, eNotas, etc.) | Stakeholder já usa Adaflow para PJ |
| Bloquear checkout sem CPF/CNPJ na v1 | Adia go-live; coleta mínima antes do primeiro pagamento pago |

## Referências

- [Plano 12g — Adaflow](../plans/12-stripe-billing/12g-adaflow-invoicing.md)
- [ADR 0014 — Stripe](0014-stripe-freemium-billing.md)
- [Adaflow — Notas Fiscais](https://help.adaflow.com/pt-BR/collections/8263002-notas-fiscais-invoice)
- [Termos Adaflow — API](https://app.adaflow.com/termos-de-uso)
