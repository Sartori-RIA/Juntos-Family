# Backlog — Melhorias futuras

**Status:** aguardando  
**Tipo:** índice de roadmap (não é um plano único de entrega)  
**Depende de:** [MVP Produto](./mvp-product.md), validação em produção

Features além do [MVP Produto](mvp-product.md). Ordem sugerida, não comprometida.

> Base: [context/juntos-project-overview.md](../context/juntos-project-overview.md)

## Google Meet automático (Calendar API)

Criação de link Meet via Google Calendar para organizadores com conta Google vinculada — **Fase 3b** do [plano landing](landing-google-meet.md).

- Escopos Calendar + refresh token
- ADR dedicado (retenção, revogação, quota)
- Fallback para link manual (já entregue na Fase 3a)

---

## Fase 2 — Enriquecimento de wishlist

Ver também [post-draw-rsvp-wishlist-notifications.md](post-draw-rsvp-wishlist-notifications.md) — e-mails ao atualizar wishlist e fluxo de desistência pós-sorteio.

### Product preview cards

Exibir ao salvar ou ao renderizar:

- Imagem do produto
- Título
- Preço estimado
- Nome da loja

**Considerações técnicas:**

- Open Graph / oEmbed onde disponível
- Job assíncrono para fetch (rate limits, timeouts)
- Fallback graceful para link simples
- Cache de metadados com TTL

**ADR necessário:** sim — scraping vs API vs OG tags

---

## Fase 3 — Organização inteligente

- Categorias por item
- Níveis de prioridade
- Marcação "most wanted"
- Reordenação drag-and-drop

**Impacto:** UX social (ajuda quem compra presente); sem impacto direto em afiliados.

---

## Fase 4 — Gift suggestions

Usuário define:

- Interesses
- Hobbies
- Orçamento

Plataforma sugere produtos com links de afiliado.

**Riscos de produto (ver guidelines):**

- Alto risco de parecer "ad-driven" se mal executado
- Requer ADR dedicado + experimento controlado
- Consentimento explícito antes de mostrar sugestões

---

## Fase 5 — Expansão geográfica

Marketplaces além do Brasil:

- Amazon US/EU
- AliExpress
- Magalu, Americanas, etc.

Cada marketplace = novo `LinkBuilder` + credenciais + testes.

> **Landing page, login Google e Google Meet** — plano em [landing-google-meet.md](landing-google-meet.md). Aquisição e eventos remotos; escopo distinto de afiliados.

---

## Fase 6 — Analytics de receita

- Dashboard interno: cliques, conversões estimadas (se APIs permitirem)
- Relatórios sazonais (Natal, Dia das Mães)
- A/B de copy de transparência (cuidado com UX)

> **Painel admin de plataforma** (usuários, ativos, países, acessos) — plano separado em [admin-analytics-dashboard.md](admin-analytics-dashboard.md). Escopo distinto: operação/produto vs. receita de afiliados.

---

## Premium (paralelo ao roadmap de wishlist)

Features de assinatura listadas em [ADR 0002](../adr/0002-hybrid-revenue-model.md) — roadmap separado, não bloqueia MVP de afiliados.

---

## Como promover item do backlog

1. Validar com produto (continua alinhado à filosofia?)
2. Escrever ADR se houver decisão arquitetural
3. Estimar e fatiar em entregas incrementais
4. Atualizar este documento (mover para plano ativo)

## Referências

- [Context](../context/affiliate-wishlist-monetization.md)
- [Plano MVP](wishlist-affiliate-mvp.md)
