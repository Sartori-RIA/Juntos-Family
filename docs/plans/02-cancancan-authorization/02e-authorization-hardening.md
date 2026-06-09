# Sub-plano 02e — Hardening de autorização (Fase E)

**Nº:** 02e  
**Épico:** [02 — CanCanCan](./README.md)  
**Status:** em progresso  
**Prioridade:** P1  
**Depende de:** Fases A–D do [02](./README.md) _(em `main`)_  
**Branch:** `feature/cancancan-authorization` _(contínuo)_

Defesa em profundidade: views, specs IDOR, review em cada PR.

---

## Tarefas

- [~] `can?` / `cannot?` nas views de evento e convite
- [ ] Specs: convidado A não acessa token B
- [ ] Specs: user B não edita evento de user A
- [ ] Checklist IDOR em PRs que tocam controllers
- [ ] Brakeman limpo em rotas de autorização

**Aceite:** nenhum botão de ação sem permissão; cobertura request nos fluxos críticos.
