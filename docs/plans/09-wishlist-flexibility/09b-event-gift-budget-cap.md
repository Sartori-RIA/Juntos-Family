# Sub-plano 09b — Teto de presente no evento

**Nº:** 09b  
**Épico:** [09 — Wishlist flexível](./README.md)  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** — (paralelo a [09a](./09a-optional-url-store-items.md))  
**Branch:** `feature/wishlist-flexibility`

Organizador define valor máximo sugerido por presente ao criar o evento.

---

## Tarefas

### Schema & model

- [x] Migration: `events.gift_budget_max` decimal(10,2), null: true
- [x] `Event` validation: numericality, allow_nil, greater_than_or_equal_to: 0

### UI organizador

- [x] Form evento: campo opcional “Teto por presente (R$)” + hint
- [x] Show evento: exibir teto se definido

### UI convite / wishlist

- [x] Banner no topo da seção wishlist: “Presentes até R$ X”
- [x] Por item: indicador se `price_min`/`price_max` ultrapassam teto (`Wishlists::BudgetHint`)

### i18n & specs

- [x] Locales `events.gift_budget_*`, `invites.wishlist.budget_*`
- [x] Model + request specs; request convite com teto visível

**Aceite:** organizador salva evento com teto; participantes veem orientação na wishlist; itens acima do teto permanecem permitidos com aviso visual.
