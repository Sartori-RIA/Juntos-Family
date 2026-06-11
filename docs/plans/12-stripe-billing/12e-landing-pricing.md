# Sub-plano 12e — Seção de planos na landing

**Nº:** 12e  
**Épico:** [12 — Stripe billing](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [12a](./12a-freemium-entitlements.md) _(preços definidos)_  
**Branch:** `feature/stripe-billing`

Exibir os três tiers na landing pública — transparência antes do cadastro, alinhado a [03 — Landing](../03-landing-google-meet.md) e [monetization-ux.md](../../guidelines/monetization-ux.md).

---

## Objetivo

Visitante entende **grátis (3 eventos)**, **R$ 10/evento** e **R$ 100/ano ilimitado** sem jargão de SaaS agressivo; CTAs levam ao cadastro (billing só após limite ou escolha explícita em Minha conta).

---

## Posicionamento na página

Inserir entre highlights e FAQ (ou após `steps` — validar no PR):

```
hero → problem → steps → audiences → highlights → pricing → faq → cta
```

Arquivo: `app/views/landing/_pricing.html.erb` + `<%= render "landing/pricing" %>` em `show.html.erb`.

---

## Conteúdo (3 colunas mobile-first)

| Coluna | Destaques copy |
|--------|----------------|
| **Grátis** | 3 eventos; sorteio, wishlist, convites; sem cartão |
| **Por evento** | R$ 10 avulso; pague só quando precisar do 4º+ |
| **Anual** | R$ 100/ano; eventos ilimitados; “ideal para quem organiza várias vezes no ano” |

- Badge opcional no anual: “Melhor custo-benefício” (10+ eventos/ano)
- Lista curta de **o que é igual** nos três (não lista features “premium” inexistentes)
- Tom: informativo, não countdown/urgência falsa

---

## CTAs

| Estado visitante | Botão principal por coluna |
|------------------|----------------------------|
| Anônimo | “Começar grátis” → `new_user_registration_path` |
| Anônimo (anual/avulso) | “Criar conta” — explicar que pagamento é após cadastro / no limite |
| Logado | Não renderizar seção na landing (`/` redireciona para eventos) — ou link “Ver meu plano” → Minha conta |

**Nota:** Checkout Stripe **não** na landing anônima na v1 — evita sessão órfã; usuário cadastra primeiro.

---

## Visibilidade

- [ ] Seção visível apenas quando `BILLING_ENABLED=1` **ou** `ENV["SHOW_PRICING_ON_LANDING"]=1` (permite preview em validação sem cobrar)
- [ ] Com billing desligado: seção oculta ou copy “Tudo gratuito por enquanto” — decidir no ADR 0014

---

## i18n

- [ ] `config/locales/views/landing/{pt-BR,en,es}.yml` — chaves `landing.pricing.*`
- [ ] Valores monetários via helper (`number_to_currency`) com locale BRL

---

## SEO / acessibilidade

- [ ] Âncora `#planos` no header/footer da landing (“Planos e preços”)
- [ ] Opcional: `GET /pricing` → mesma partial ou redirect `/#planos` (canonical único)
- [ ] Tabela/cards com headings semânticos (`h2` seção, `h3` por plano)

---

## Testes

- [ ] Request spec: landing inclui seção quando flag ativa
- [ ] Request spec: seção ausente quando billing desligado e sem preview flag
- [ ] Helper spec: formatação preços

**Aceite:** visitante mobile vê três opções claras; CTA grátis converte; copy pt-BR/en/es consistente com paywall ([12b](./12b-event-creation-paywall.md)).
