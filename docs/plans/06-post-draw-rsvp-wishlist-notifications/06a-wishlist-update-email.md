# Sub-plano 06a — E-mail de wishlist atualizada pós-sorteio

**Nº:** 06a  
**Épico:** [06 — Notificações pós-sorteio](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md)  
**Branch:** `feature/post-draw-wishlist-email`

Notificar o **giver** quando o sorteado adiciona itens após o sorteio.

---

## Tarefas

- [ ] `NotifyWishlistUpdateJob` — dispara em create/destroy de `WishlistItem` se `event.drawn?`
- [ ] `ParticipantMailer#wishlist_updated(giver, receiver, event)`
- [ ] Debounce 15 min (múltiplos itens → um e-mail)
- [ ] i18n mailer pt-BR, en, es
- [ ] Specs: job para giver correto; sem leak entre tokens

**Aceite:** giver recebe e-mail com link do convite (wishlist ao vivo).
