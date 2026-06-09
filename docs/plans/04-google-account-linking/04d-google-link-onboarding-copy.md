# Sub-plano 04d — Copy de prevenção no cadastro/login

**Nº:** 04d  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** completo  
**Prioridade:** P3  
**Depende de:** [04a](./04a-google-link-my-account.md)  
**Branch:** `feature/google-account-linking`

---

## Tarefas

- [x] Nota em `devise/registrations/new` e `devise/sessions/new` (quando OAuth habilitado)
- [x] Log info em `:link_required` / falhas de link — sem PII (só `user_id`, `error_key`)

**Aceite:** copy orienta “use o **mesmo e-mail**” entre senha e Google.
