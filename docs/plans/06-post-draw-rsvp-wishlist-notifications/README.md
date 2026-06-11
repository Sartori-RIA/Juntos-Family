# Plano 06 — Notificações pós-sorteio _(épico)_

**Nº:** 06  
**Arquivo:** `06-post-draw-rsvp-wishlist-notifications/README.md`  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md)  
**Backlog:** [BL-010](../99-backlog.md)–[BL-012](../99-backlog.md)

Comportamento quando convidados mudam wishlist ou RSVP **após** o sorteio.

---

## Comportamento entregue

| Situação | Comportamento |
|----------|---------------|
| Wishlist atualizada pós-sorteio | E-mail debounced ao **giver** |
| RSVP → recusado pós-sorteio | Organizador + pares afetados notificados; badge **Ação necessária** |
| Organizador responde | Transferência local, redraw (≥7 dias) ou manter |

---

## Sub-planos

| Nº | Entrega | Prioridade | Status |
|----|---------|------------|--------|
| [06a](./06a-wishlist-update-email.md) | E-mail wishlist ao giver | P2 | completo |
| [06b](./06b-rsvp-decline-alerts.md) | Alertas desistência | P2 | completo |
| [06c](./06c-draw-reassignment-ui.md) | UI resorteio / transferência | P3 | completo |

**Ordem sugerida:** 06a (baixo risco, alto valor) → 06b → 06c

---

## Definição de pronto (épico mínimo)

- [x] 06a + 06b completos
- [x] 06c completo

---

## Referências

- [01 — MVP](../01-mvp-product.md) fases 5–6
- [99 — Backlog](../99-backlog.md)
