# Sub-plano 04b — Desvincular conta Google

**Nº:** 04b  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [04a — Vincular em Minha conta](./04a-google-link-my-account.md)  
**Branch:** `feature/google-account-linking`

Permitir remover `UserIdentity` Google quando o usuário ainda tem senha.

---

## Regras

| Condição | Ação |
|----------|------|
| `oauth_only?` | Desvincular bloqueado + hint “defina senha antes” |
| Senha + identity | `DELETE` remove identity |
| Sem senha e sem outro provider | Bloquear remoção |

---

## Tarefas

- [ ] `UserGoogleIdentitiesController#destroy`
- [ ] UI: botão secundário + `data-turbo-confirm`
- [ ] Specs: oauth_only bloqueado; com senha remove identity

**Aceite:** usuário híbrido desvincula Google e entra só com senha.
