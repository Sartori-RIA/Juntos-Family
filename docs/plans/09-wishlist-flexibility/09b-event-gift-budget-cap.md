# Sub-plano 09b — Teto de presente no evento

**Nº:** 09b  
**Épico:** [09 — Wishlist flexível](./README.md)  
**Status:** aguardando  
**Prioridade:** P1  
**Depende de:** — (paralelo a [09a](./09a-optional-url-store-items.md))  
**Branch:** `feature/wishlist-flexibility`

Organizador define valor máximo sugerido por presente ao criar o evento.

---

## Decisão de produto

Exemplo: organizador marca **“Máximo R$ 50 por presente”**.

| Campo | Regra |
|-------|-------|
| `events.gift_budget_max` | Decimal, opcional, `>= 0` |
| Enforcement | **Informativo** — exibir no convite, wishlist e e-mails; não bloquear itens acima do teto |
| UX item acima do teto | Badge ou texto suave “Acima do teto do evento (R$ 50)” para o giver |

Futuro (fora deste sub-plano): bloquear ou alertar organizador — backlog.

---

## Tarefas

### Schema & model

- [ ] Migration: `events.gift_budget_max` decimal(10,2), null: true
- [ ] `Event` validation: numericality, allow_nil, greater_than_or_equal_to: 0

### UI organizador

- [ ] Form evento: campo opcional “Teto por presente (R$)” + hint
- [ ] Show evento: exibir teto se definido

### UI convite / wishlist

- [ ] Banner ou linha no topo da seção wishlist: “Presentes até R$ X” (se teto definido)
- [ ] Por item: indicador se `price_min`/`price_max` ultrapassam teto (helper `Wishlists::BudgetHint`)

### i18n & specs

- [ ] Locales `events.gift_budget_*`, `invites.wishlist.budget_*`
- [ ] Model + request specs; system spec convite com teto visível

**Aceite:** organizador salva evento com teto; participantes veem orientação na wishlist; itens acima do teto permanecem permitidos com aviso visual.
