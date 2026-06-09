# Sub-plano 02e — Hardening de autorização (Fase E)

**Nº:** 02e  
**Épico:** [02 — CanCanCan](./README.md)  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** Fases A–D do [02](./README.md) _(em `main`)_  
**Branch:** `feature/cancancan-authorization` _(contínuo)_

Defesa em profundidade: views, specs IDOR, review em cada PR.

---

## Tarefas

- [x] `can?` / `cannot?` nas views de evento e convite
- [x] Specs: convidado A não acessa token B (wishlist IDOR)
- [x] Specs: user B não edita evento de user A
- [x] Checklist IDOR em PRs que tocam controllers — [`authorization-idor-checklist.md`](../../guidelines/authorization-idor-checklist.md)
- [x] Brakeman sem novos alertas em rotas de autorização (warning pré-existente em `ApplicationController`)

**Aceite:** nenhum botão de ação sem permissão; cobertura request nos fluxos críticos.
