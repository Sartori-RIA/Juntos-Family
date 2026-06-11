# Sub-plano 06c — UI de resorteio e transferência de par

**Nº:** 06c  
**Épico:** [06 — Notificações pós-sorteio](./README.md)  
**Status:** completo  
**Prioridade:** P3  
**Depende de:** [06b — Alertas RSVP](./06b-rsvp-decline-alerts.md)  
**Branch:** `feature/draw-reassignment-ui`

Ações do organizador após desistência — **não** automáticas no primeiro release.

---

## Opções de produto

| Ação | Descrição |
|------|-----------|
| Resorteio total | Invalida draw; novo sorteio |
| Reparo de cadeia | Quem tirava o desistente passa a tirar quem ele tirava (automático) |
| Manter | Organizador resolve fora do app |

---

## Tarefas

- [x] Banner “Ação necessária” no evento sorteado (`_organizer_action_banner`)
- [x] Serviço `Events::ChainRepair` (reparo automático da cadeia + exclusões)
- [x] Serviço `Events::Redraw` (reutilizar draw existente)
- [x] E-mails aos pares afetados após ação (`NotifyPairReassignmentJob`)
- [x] Specs: exclusões respeitadas; redraw e dismiss

**Aceite:** organizador escolhe ação explicitamente; sorteio permanece válido ou é refeito com consentimento.
