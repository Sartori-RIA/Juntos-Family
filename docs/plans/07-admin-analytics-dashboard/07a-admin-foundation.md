# Sub-plano 07a — Admin: fundação e overview

**Nº:** 07a  
**Épico:** [07 — Admin & analytics](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [01 — MVP](../01-mvp-product.md), deploy validação, **ADR admin**  
**Branch:** `feature/admin-foundation`

Campo `admin`, namespace `/admin`, métricas SQL diretas (Fases 1a–1c).

---

## Tarefas

- [ ] ADR admin (coleta, retenção, acesso)
- [ ] Migration: `users.admin`, `last_seen_at`, `preferred_locale`, `country_code` (opcional)
- [ ] `Ability`: `can :manage, :admin_dashboard` se `user.admin?`
- [ ] **Admin só via `rails console`** — nunca mass-assignable
- [ ] `/admin` overview: totais + novos 30d + DAU/WAU/MAU organizadores
- [ ] Métricas produto: eventos, sorteios, participantes, wishlists
- [ ] Specs: não-admin 403; `admin: true` em params ignorado

**Aceite:** equipe vê overview em produção com um admin promovido no console.
