# Plano — Notificações pós-sorteio e mudanças de RSVP

**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [MVP Produto](./mvp-product.md)  
**Branch:** `feature/post-draw-notifications`

Comportamento desejado quando convidados atualizam wishlist ou desistem após o sorteio.

> **Nota:** MVP atual não implementa estes fluxos.  
> **Relacionado:** [mvp-product.md](mvp-product.md) fases 5–6, [future-enhancements.md](future-enhancements.md)

---

## Comportamento hoje (MVP)

| Situação | O que acontece |
|----------|----------------|
| Convidado adiciona item na wishlist **após** o sorteio | Item fica salvo; **sem e-mail** para quem sorteou |
| Quem sorteou revisita o link do convite | Vê a wishlist **atualizada** do sorteado (leitura ao vivo) |
| Convidado muda RSVP para **recusado** após sorteio | Status atualiza; **organizador não é notificado**; sorteio **não** é refeito |

---

## Wishlist — novos itens após sorteio

### Objetivo

Quem sorteou deve descobrir novas ideias de presente sem precisar revisitar o link manualmente.

### Proposta

1. **`NotifyWishlistUpdateJob`** — dispara ao `create`/`destroy` de `WishlistItem` se `event.drawn?`
2. Destinatário: `assignment_as_giver.receiver` → na verdade o **giver** (quem comprou) recebe e-mail quando o **receiver** (sorteado) adiciona item
3. Mailer: `ParticipantMailer#wishlist_updated(giver, receiver, event)`
4. Rate limit: agrupar múltiplos itens em 15 min (debounce) para não spammar
5. Link no e-mail: convite do giver (já mostra wishlist do receiver)

### i18n

Chaves em `config/locales/mailers/participant_mailer/` (pt-BR, en, es).

---

## RSVP — desistência após sorteio

### Objetivo

Organizador age a tempo (resortear, substituir par, avisar envolvidos).

### Regras de negócio propostas

1. **Notificar organizador** quando `rsvp_status` muda para `declined` e `event.drawn?`
2. **Janela mínima:** só processar ações automáticas de resorteio se faltarem **≥ 7 dias** para `event_on` (configurável)
3. **Escopo de notificação:** apenas pessoas envolvidas no par afetado:
   - quem sorteou o desistente (giver)
   - quem foi sorteado pelo desistente (receiver)
   - organizador
4. **Ações do organizador** (UI futura, não automática no MVP+1):
   - **Resortear todo o evento** (invalida draw atual)
   - **Transferência local:** trocar só o par do desistente (giver ↔ outro receiver válido respeitando exclusões)
   - **Manter sorteio** e tratar manualmente (ex.: presente simbólico)

### Implementação sugerida

```
Participant#update (RSVP)
  → RsvpChangeHandler.call(participant, previous_status)
      → if declined? && event.drawn?
          → NotifyOrganizerDeclineJob
          → NotifyAffectedPairsJob (giver + receiver do desistente)
          → flag event: needs_organizer_action (badge no dashboard)
```

### Resorteio parcial vs total

| Cenário | Recomendação |
|---------|--------------|
| ≥ 7 dias, 1 desistente | Oferecer transferência local + e-mail aos 2 afetados |
| &lt; 7 dias | Só alerta organizador; sem resorteio automático |
| 2+ desistentes | Sugerir resorteio total |

---

## Ordem de entrega

1. E-mail wishlist atualizada (baixo risco, alto valor)
2. Alerta organizador em decline pós-sorteio
3. Badge “ação necessária” no evento
4. UI de resorteio / transferência (fase posterior)

---

## Testes obrigatórios

- Item adicionado pós-sorteio → job enfileirado para giver correto
- Decline pós-sorteio → mailer para organizador + par afetado
- Decline com evento em &lt; 7 dias → sem resorteio sugerido automático
- Token A não revela wishlist de B
