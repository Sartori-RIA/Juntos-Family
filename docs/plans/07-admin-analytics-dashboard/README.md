# Plano 07 — Painel Admin e Analytics _(épico)_

**Nº:** 07  
**Arquivo:** `07-admin-analytics-dashboard/README.md`  
**Status:** em progresso  
**Prioridade:** P0  
**Depende de:** [01 — MVP](../01-mvp-product.md), deploy validação  
**Branch:** `feature/admin-analytics` _(sub-branches por fase)_  
**Backlog:** [BL-013](../99-backlog.md)–[BL-014](../99-backlog.md)

Dashboard interno: usuários, ativos, uso, geografia, tráfego. **Não** é painel do organizador de evento.

> **ADR admin:** redigir em [07a](./07a-admin-foundation.md) antes de instrumentação em produção

---

## Objetivo

Responder: quantos cadastros, quem volta (DAU/WAU/MAU), funil convite→RSVP→sorteio, países, rotas.

---

## Princípios

1. Monolith Rails ([ADR 0005](../../adr/0005-rails-monolith-architecture.md))
2. Eventos first-party antes de PostHog/Plausible
3. Agregados diários na UI — não full scan
4. LGPD: minimizar PII; admin **só via console**

---

## Sub-planos

| Nº | Entrega | Esforço | Status |
|----|---------|---------|--------|
| [07a](./07a-admin-foundation.md) | Admin + overview SQL | P | em progresso |
| [07b](./07b-platform-events-aggregates.md) | Event log + gráficos | M | aguardando |
| [07c](./07c-admin-geography.md) | Países e locale | M | aguardando |
| [07d](./07d-admin-traffic.md) | Ahoy + tráfego | M–G | aguardando |
| [07e](./07e-admin-ops-exports.md) | CSV + alertas | G | aguardando |

**Ordem:** 07a → 07b → 07c → (07d, 07e conforme escala)

---

## Métricas (referência)

Definições completas permanecem neste épico para consulta:

| Área | Exemplos |
|------|----------|
| Usuários | total, novos, ativação 7d |
| Ativos | DAU/WAU/MAU organizadores; convidados via token |
| Produto | eventos, convites, sorteios, wishlists |
| Geo | `country_code`, locale pt-BR/en/es |

Instrumentação: `PlatformAnalytics.track` — ver [07b](./07b-platform-events-aggregates.md).

---

## Definição de pronto (épico mínimo)

- [ ] 07a + 07b + 07c para validação inicial
- [ ] Política de privacidade atualizada antes de tracking em prod
- [ ] 07d/07e quando escala exigir

---

## Referências

- [Métricas de produto](../../context/juntos-project-overview.md)
- [02 — CanCanCan](../02-cancancan-authorization/README.md)
- [Analytics receita afiliados](../99-future-enhancements.md#fase-6--analytics-de-receita) — escopo distinto
