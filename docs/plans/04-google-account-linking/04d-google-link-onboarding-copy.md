# Sub-plano 04d — Copy de prevenção no cadastro/login

**Nº:** 04d  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** aguardando  
**Prioridade:** P3  
**Depende de:** [04a](./04a-google-link-my-account.md) _(pode entregar em paralelo)_  
**Branch:** `feature/google-account-linking`

Reduzir tentativas de “segundo cadastro” com o mesmo e-mail.

---

## Tarefas

- [ ] Nota em `devise/registrations/new` e `devise/sessions/new` (quando OAuth habilitado)
- [ ] Log info em `:link_required` / falhas de link — sem PII (só `user_id`, `error_key`)

**Aceite:** copy orienta “use o **mesmo e-mail**” entre senha e Google.
