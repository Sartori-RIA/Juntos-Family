# Planos — Juntos Family

Índice de planos de implementação. Cada documento é autocontido: objetivo, fases, checkboxes e critérios de aceite.

**Assistentes de IA:** ler [AGENTS.md](../../AGENTS.md) e o plano ativo antes de codificar. Novos planos: copiar [TEMPLATE.md](./TEMPLATE.md).

**Workflow:** atualizar status e checkboxes **no mesmo PR** da implementação — ver [git-workflow.md](../guidelines/git-workflow.md#rastreamento-de-planos).

## Rastreamento

| Camada | Propósito |
|--------|-----------|
| **Plano** (`docs/plans/*.md`) | Escopo, fases, checkboxes — fonte de verdade |
| **Coluna Status (abaixo)** | Progresso de alto nível |
| **GitHub Issue / PR** | Discussão, assignee, `Closes #N` (opcional) |

## Valores de status

| Status | Significado |
|--------|-------------|
| **aguardando** | Não iniciado ou bloqueado por dependência / validação de produto |
| **em progresso** | Implementação ativa (parcial ou hardening contínuo) |
| **completo** | Escopo do plano entregue; sistema utilizável naquele recorte |

**Checkboxes dentro dos planos:** `[ ]` aguardando · `[~]` em progresso · `[x]` completo

> Convenção adaptada de [uButeco workflow-plans-and-git](https://github.com/Sartori-RIA/ubuteco_api/blob/master/docs/workflow-plans-and-git.md) — valores em português para alinhar com a documentação do Juntos.

## Ordem sugerida

| Plano | Status | Prioridade | Depende de |
|-------|--------|------------|------------|
| [MVP Produto](./mvp-product.md) | completo | P0 | — |
| [CanCanCan — autorização](./cancancan-authorization.md) | em progresso | P1 | MVP |
| [Notificações pós-sorteio](./post-draw-rsvp-wishlist-notifications.md) | aguardando | P2 | MVP, deploy validação |
| [Landing, Google Sign-In e Meet](./landing-google-meet.md) | em progresso | P2 | deploy validação |
| [Painel admin & analytics](./admin-analytics-dashboard.md) | aguardando | P2 | deploy validação, ADR admin |
| [Wishlist com afiliados](./wishlist-affiliate-mvp.md) | aguardando | P3 | validação + contas afiliado |
| [Backlog futuro](./future-enhancements.md) | aguardando | — | índice de roadmap |

**Próximo passo operacional (fora de plano):** deploy de validação (Kamal + Postgres + `SENTRY_DSN`) — ver [AGENTS.md](../../AGENTS.md#deploy-kamal--postgres).

**Em progresso:** [CanCanCan — autorização](./cancancan-authorization.md) (Fase E) · [Landing — Fase 1](./landing-google-meet.md).

Ao iniciar um plano, atualizar o header `**Status:**` e a tabela acima. Branch: `feature/<slug>` (um plano por branch quando possível).

## Também ver

| Doc | Propósito |
|-----|-----------|
| [docs/README.md](../README.md) | Índice geral |
| [context/](../context/) | Visão de produto |
| [adr/](../adr/) | Decisões arquiteturais |
| [guidelines/](../guidelines/) | UX, engenharia, i18n |
