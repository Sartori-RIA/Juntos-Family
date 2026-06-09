# Plano 09 — Wishlist flexível e teto de presente _(épico)_

**Nº:** 09  
**Arquivo:** `09-wishlist-flexibility/README.md`  
**Status:** aguardando  
**Prioridade:** P1  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md) (Fase 5 entregue)  
**Branch:** `feature/wishlist-flexibility`  
**Backlog:** [BL-052](../99-backlog.md)–[BL-053](../99-backlog.md)

Ajustes de produto pós-MVP: itens sem link (loja física) e teto de valor definido pelo organizador.

> **ADR:** [0008](../../adr/0008-wishlist-open-url-policy.md) — emenda URL opcional  
> **Segurança:** validação de URL só quando informada — [wishlist-url-security.md](../../guidelines/wishlist-url-security.md)

---

## Objetivo

1. Participante pode cadastrar desejo **sem URL** (ex.: “camiseta regata da loja Descontão”).
2. Organizador pode definir **teto por presente** ao criar/editar evento (ex.: máximo R$ 50).

---

## Decisões de produto

| Decisão | Escolha |
|---------|---------|
| URL do item | **Opcional** — obrigatório ter URL **ou** descrição textual |
| Descrição do item | Campo `description` (string) — ex.: produto + loja física |
| Validação de URL | Só roda `UrlSafetyValidator` se `url` presente |
| Teto no evento | `events.gift_budget_max` (decimal, opcional) — orientação para quem compra |
| Enforcement | **Informativo** no MVP deste épico — exibir aviso se item ultrapassar teto; não bloquear save |
| Afiliados ([08](../08-wishlist-affiliate-mvp.md)) | Itens sem URL ignoram transformação de afiliado |

---

## Sub-planos

| Nº | Entrega | Status |
|----|---------|--------|
| [09a](./09a-optional-url-store-items.md) | URL opcional + `description` + UI | aguardando |
| [09b](./09b-event-gift-budget-cap.md) | Teto no evento + exibição convite/wishlist | aguardando |

**Ordem:** 09a → 09b (09b pode exibir teto na wishlist independentemente)

---

## Estado atual (MVP Fase 5)

- `WishlistItem` exige `url` (`validates :url, presence: true`)
- Schema: `url` NOT NULL; sem `description`
- `Event` sem campo de orçamento/teto

---

## Definição de pronto (épico)

- [ ] ADR 0008 emendado (URL opcional)
- [ ] Sub-planos 09a–09b completos
- [ ] Specs model + request + system (convite) verdes
- [ ] i18n pt-BR, en, es

---

## Referências

- [01 — Fase 5 Wishlists](../01-mvp-product.md#fase-5--wishlists)
- [ADR 0008](../../adr/0008-wishlist-open-url-policy.md)
