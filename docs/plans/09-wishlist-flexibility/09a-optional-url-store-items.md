# Sub-plano 09a — URL opcional e itens de loja física

**Nº:** 09a  
**Épico:** [09 — Wishlist flexível](./README.md)  
**Status:** aguardando  
**Prioridade:** P1  
**Depende de:** —  
**Branch:** `feature/wishlist-flexibility`

Permitir wishlist sem link — produtos de loja física descritos em texto.

---

## Decisão de produto

Exemplo válido **sem URL**:

> Camiseta regata da loja Descontão — tamanho M, cor preta

| Campo | Regra |
|-------|-------|
| `url` | Opcional |
| `description` | Obrigatório se `url` em branco; opcional se URL presente (complemento) |
| `notes` | Continua opcional (detalhes extras: tamanho, cor, etc.) |
| `price_min` / `price_max` | Opcionais — faixa estimada do item |

---

## Tarefas

### Schema & model

- [ ] Migration: `wishlist_items.description` string; `wishlist_items.url` nullable
- [ ] `WishlistItem`: remover `validates :url, presence: true`
- [ ] Validação custom: `url_or_description_present`
- [ ] `url_must_be_safe` — skip se `url.blank?`

### UI convite

- [ ] Form: URL não required; campo descrição com placeholder (ex.: “Camiseta regata — loja Descontão”)
- [ ] Lista: se URL → link externo; se só descrição → texto em destaque (sem link quebrado)
- [ ] Hint: “Link opcional — use descrição para loja física”

### i18n & specs

- [ ] Locales `invites.wishlist.*`
- [ ] Model spec: válido sem URL com descrição; inválido sem ambos
- [ ] Request spec: POST item só descrição

**Aceite:** participante salva item sem URL; quem sorteou vê descrição legível na wishlist.
