# Sub-plano 06c — UI de resorteio e transferência de par

**Nº:** 06c  
**Épico:** [06 — Notificações pós-sorteio](./README.md)  
**Status:** aguardando  
**Prioridade:** P3  
**Depende de:** [06b — Alertas RSVP](./06b-rsvp-decline-alerts.md)  
**Branch:** `feature/draw-reassignment-ui`

Ações do organizador após desistência — **não** automáticas no primeiro release.

---

## Opções de produto

| Ação | Descrição |
|------|-----------|
| Resorteio total | Invalida draw; novo sorteio |
| Transferência local | Troca par do desistente respeitando exclusões |
| Manter | Organizador resolve fora do app |

---

## Tarefas

- [ ] Tela/modal “Ação necessária” no evento sorteado
- [ ] Serviço `Events::LocalPairTransfer` (validação exclusões)
- [ ] Serviço `Events::Redraw` (reutilizar draw existente)
- [ ] E-mails aos pares afetados após ação
- [ ] Specs: exclusões respeitadas; audit trail mínimo

**Aceite:** organizador escolhe ação explicitamente; sorteio permanece válido ou é refeito com consentimento.
