# Sub-plano 12g — NFS-e via Adaflow API

**Nº:** 12g  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando _(credenciais API Adaflow)_  
**Prioridade:** P2  
**Depende de:** [12c](./12c-stripe-pay-per-event.md) ou [12d](./12d-stripe-subscription.md) _(pagamento confirmado)_  
**Branch:** `feature/stripe-billing` ou `feature/adaflow-invoicing`  
**ADR:** [0015](../../adr/0015-adaflow-invoicing.md)

Automatizar emissão de **NFS-e** após cobrança Stripe, usando a API Adaflow (acesso pendente).

---

## Objetivo

Organizador paga (R$ 10 avulso ou R$ 100/ano) → webhook Stripe confirma → job emite NFS-e na Adaflow → organizador recebe comprovante fiscal.

Pagamento e nota são **independentes**: falha na NF não remove crédito/assinatura.

---

## Pré-requisitos (stakeholder)

- [ ] Credenciais API Adaflow recebidas
- [ ] Documentação de endpoints (emitir NF, consultar status, cancelar)
- [ ] Alinhamento contábil: descrição do serviço, código de serviço municipal, tratamento de **assinatura anual** (NF por `invoice.paid` vs. recorrência no app Adaflow)
- [ ] CNPJ emissor configurado na Adaflow

---

## Modelo de dados (proposta)

| Tabela / coluna | Uso |
|-----------------|-----|
| `billing_invoices` | Espelho local: `user_id`, `stripe_checkout_session_id` ou `stripe_invoice_id`, `adaflow_id`, `status`, `amount_cents`, `issued_at`, `pdf_url` |
| `users.tax_id` (ou `billing_profiles`) | CPF/CNPJ do tomador — validação BR |
| `users.billing_*` | Endereço/campos exigidos pela API (TBD após docs) |

---

## Fluxo

1. [ ] Coleta fiscal: CPF/CNPJ (+ endereço se necessário) em Minha conta ou antes do checkout
2. [ ] `Billing::Invoicing::IssueFromStripePayment` — monta payload Adaflow a partir de User + Payment/Invoice Stripe
3. [ ] Enfileirar em `checkout.session.completed` (payment) e `invoice.paid` (subscription)
4. [ ] Idempotência: não reemitir se `billing_invoices` já existir para o mesmo `stripe_*_id`
5. [ ] Sucesso: e-mail ao usuário com link/PDF da NF (Adaflow ou mailer Juntos)
6. [ ] Falha: retry job; Sentry; fila admin “NF pendente” (opcional v1)

---

## Configuração

- [ ] `.env.example`: `ADAFLOW_API_BASE_URL`, `ADAFLOW_API_TOKEN`, `INVOICING_ENABLED=0`
- [ ] Railway secrets — mesma política que Stripe

---

## Testes

- [ ] Service spec com stubs HTTP (WebMock) — payload mínimo
- [ ] Job spec: idempotência, não regredir entitlement em falha
- [ ] Sandbox Adaflow quando disponível

**Aceite:** pagamento test mode Stripe gera registro `billing_invoices` e chamada à API (mock ou sandbox); usuário com CPF/CNPJ válido.

---

## Fora de escopo (12g v1)

- Cancelamento automático de NF
- NF para tier gratuito (R$ 0)
- Download em lote no admin
