# ADR 0007 — Gratuito durante fase de validação

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto

## Contexto

Antes de monetizar, o Juntos precisa validar demanda, comportamento de compartilhamento, UX e crescimento orgânico. Cobrança ou integração comercial prematura distorce métricas e adiciona complexidade.

Existem duas visões de monetização futura documentadas:

1. **Freemium / pay-per-event** — [context/juntos-project-overview.md](../context/juntos-project-overview.md)
2. **Afiliados em wishlist + premium** — [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)

Ambas são compatíveis em fases posteriores.

## Decisão

### Fase 1 — Validação (MVP launch)

- Produto **100% gratuito**
- Sem paywall, sem afiliados, sem premium
- Wishlist armazena URLs **originais** (sem transformação de afiliado)
- Foco em métricas: convites/evento, eventos criados, sorteios concluídos, retenção sazonal

### Fase 2 — Pós-validação (critérios TBD)

Ativar monetização quando validação atingir thresholds definidos pelo stakeholder (ex.: N eventos/mês, taxa de convite, retenção).

Opções a avaliar então:

| Modelo | Quando faz sentido |
|--------|-------------------|
| Freemium ($2–5/mês) | Power users, múltiplos eventos, temas |
| Pay-per-event | Eventos grandes acima de X participantes |
| Afiliados em wishlist | Escala orgânica; sustenta tier free |
| Híbrido | [ADR 0002](0002-hybrid-revenue-model.md) |

## Consequências

### Positivas

- MVP mais simples e rápido (sem billing, sem programas de afiliado)
- UX pura para medir product-market fit
- Infra permanece barata

### Negativas

- Receita zero na validação
- Retrabalho leve ao ligar afiliados depois (serviço já planejado em [plans/08-wishlist-affiliate-mvp.md](../plans/08-wishlist-affiliate-mvp.md))

## Ordem de implementação recomendada

1. MVP produto completo (eventos, sorteio, wishlist simples) — **agora**
2. Medir e validar
3. Afiliados em wishlist — **primeira monetização sugerida** (baixa fricção)
4. Premium / freemium — conforme demanda → [ADR 0014](0014-stripe-freemium-billing.md) + [plano 12](../plans/12-stripe-billing/README.md)

## Referências

- [ADR 0001 — Afiliados](0001-affiliate-monetization-strategy.md) (futuro)
- [ADR 0002 — Híbrido](0002-hybrid-revenue-model.md) (futuro)
- [ADR 0014 — Stripe freemium](0014-stripe-freemium-billing.md) (implementação pós-validação)
- [Plano — MVP Produto](../plans/01-mvp-product.md)
