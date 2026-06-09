# Sub-plano 07a — Admin: fundação e overview

**Nº:** 07a  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [01 — MVP](../01-mvp-product.md), deploy validação, **ADR admin**  
**Branch:** `feature/admin-foundation`

Campo `admin`, namespace `/admin`, métricas SQL diretas (Fases 1a–1c).

---

## Tarefas

- [x] ADR admin ([0013](../../adr/0013-admin-analytics-policy.md))
- [x] Migration: `users.admin`, `last_seen_at`
- [x] `Ability`: `can :manage, :admin_dashboard` se `user.admin?`
- [x] **Admin só via `rails console`** — não expor em strong params; promover com `User.where(email: "...").update_all(admin: true)`
- [x] `/admin` overview: totais + novos 30d + DAU/WAU/MAU organizadores
- [x] Métricas produto: eventos, sorteios, participantes, wishlists
- [x] Specs: não-admin 403; `admin: true` em params ignorado

**Aceite:** equipe vê overview em produção com um admin promovido no console.
