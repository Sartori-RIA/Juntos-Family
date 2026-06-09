# Plano 07 — Painel Admin e Analytics _(épico)_

**Nº:** 07  
**Arquivo:** `07-admin-analytics-dashboard/README.md`  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** [01 — MVP](../01-mvp-product.md), deploy validação  
**Branch:** `feature/admin-analytics`  
**Backlog:** [BL-013](../99-backlog.md)–[BL-014](../99-backlog.md)

Dashboard interno: usuários, ativos, uso, geografia, tráfego. **Não** é painel do organizador de evento.

> **ADR:** [0013](../../adr/0013-admin-analytics-policy.md)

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
| [07a](./07a-admin-foundation.md) | Admin + overview SQL | P | completo |
| [07b](./07b-platform-events-aggregates.md) | Event log + gráficos | M | completo |
| [07c](./07c-admin-geography.md) | Países e locale | M | completo |
| [07d](./07d-admin-traffic.md) | Ahoy + tráfego | M–G | completo |
| [07e](./07e-admin-ops-exports.md) | CSV + alertas | G | completo |

**Ordem:** 07a → 07b → 07c → 07d → 07e

---

## Métricas (referência)

| Área | Exemplos |
|------|----------|
| Usuários | total, novos, ativação 7d |
| Ativos | DAU/WAU/MAU organizadores; convidados via token |
| Produto | eventos, convites, sorteios, wishlists |
| Geo | `country_code`, locale pt-BR/en/es |

Instrumentação: `PlatformAnalytics.track` — ver [07b](./07b-platform-events-aggregates.md).

---

## Definição de pronto (épico)

- [x] 07a–07e entregues
- [ ] Política de privacidade atualizada antes de tracking em prod _(operacional)_
- [x] Blazer opcional descartado — CSV + painel cobrem validação

---

## Referências

- [Métricas de produto](../../context/juntos-project-overview.md)
- [02 — CanCanCan](../02-cancancan-authorization/README.md)
