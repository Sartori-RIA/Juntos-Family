# Sub-plano 09a — URL opcional e itens de loja física

**Nº:** 09a  
**Épico:** [09 — Wishlist flexível](./README.md)  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** —  
**Branch:** `feature/wishlist-flexibility`

Permitir wishlist sem link — produtos de loja física descritos em texto.

---

## Tarefas

### Schema & model

- [x] Migration: `wishlist_items.description` string; `wishlist_items.url` nullable
- [x] `WishlistItem`: remover `validates :url, presence: true`
- [x] Validação: `description` obrigatório se `url` em branco
- [x] `url_must_be_safe` — skip se `url.blank?`

### UI convite

- [x] Form: URL não required; campo descrição com placeholder
- [x] Lista: se URL → link externo; se só descrição → texto em destaque
- [x] Hint: “Link opcional — use descrição para loja física”

### i18n & specs

- [x] Locales `invites.wishlist.*`
- [x] Model spec: válido sem URL com descrição; inválido sem ambos
- [x] Request spec: POST item só descrição

**Aceite:** participante salva item sem URL; quem sorteou vê descrição legível na wishlist.
