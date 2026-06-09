# Plano 08 — Wishlist com afiliados (pós-validação)

**Nº:** 08  
**Arquivo:** `08-wishlist-affiliate-mvp.md`  
**Status:** aguardando  
**Prioridade:** P3  
**Depende de:** [01 — MVP Produto](./01-mvp-product.md), validação de produto, contas de afiliado  
**Branch:** `feature/wishlist-affiliates`

Plano técnico para transformação de URLs em links de afiliado. **Não faz parte do MVP inicial** — implementar após validação do produto.

Ver: [ADR 0007](../adr/0007-free-during-validation.md), [MVP Produto](01-mvp-product.md) (Fase 5 — wishlist com URLs validadas).

## Objetivo

Monetizar wishlists convertendo URLs de marketplaces com programa de afiliado (ML, Shopee, Amazon BR). Demais lojas continuam com URL original — ver [ADR 0008](../adr/0008-wishlist-open-url-policy.md).

## Pré-requisito

Fase 5 do MVP concluída: wishlist + `UrlSafetyValidator` + testes.

## Fases

### Fase 0 — Pré-requisitos

- [x] Contexto de produto documentado
- [x] ADRs e guidelines publicados
- [x] Política de URLs abertas ([ADR 0008](../adr/0008-wishlist-open-url-policy.md))
- [ ] Contas e IDs de afiliado: Mercado Livre, Shopee, Amazon BR
- [ ] Documentar parâmetros de afiliado por marketplace (tabela abaixo)

### Fase 1 — Campos de afiliado

Estender `WishlistItem`:

| Campo | Tipo | Notas |
|-------|------|-------|
| `affiliate_url` | string | null se marketplace sem programa |
| `marketplace` | string | `mercado_livre`, `shopee`, `amazon_br`, `other` |

URL sempre passa por `UrlSafetyValidator` **antes** de qualquer transformação.

### Fase 2 — Serviço de afiliados

```
app/services/affiliate/
  marketplace_detector.rb
  url_normalizer.rb
  affiliate_link_builder.rb
  mercado_livre_link_builder.rb
  shopee_link_builder.rb
  amazon_br_link_builder.rb
```

**Fluxo:**

```
URL input → UrlSafetyValidator → MarketplaceDetector
           → (if affiliate marketplace) Normalizer → LinkBuilder → affiliate_url
           → (if other) store normalized original only
```

### Fase 3 — Controllers

- Processar afiliado no **create/update**, não on read
- Revalidar URL em update

### Fase 4 — UI

- Aviso de transparência ([guideline](../guidelines/affiliate-transparency.md))
- Sem mudança visual agressiva; link continua discreto

### Fase 5 — Observabilidade

- Log: conversão afiliado ok/falha, marketplace `other`
- Métricas por marketplace

## Parâmetros de afiliado (placeholder)

> Não commitar secrets.

| Marketplace | Parâmetro(s) | Credencial env |
|-------------|--------------|----------------|
| Mercado Livre | TBD | `AFFILIATE_ML_ID` |
| Shopee | TBD | `AFFILIATE_SHOPEE_ID` |
| Amazon BR | `tag` | `AFFILIATE_AMAZON_TAG` |

## Critérios de aceite

1. URL Magalu (sem afiliado) continua funcionando como no MVP
2. URL ML/Shopee/Amazon BR gera `affiliate_url` distinta
3. URL maliciosa rejeitada igual ao MVP
4. Testes: validator + detector + builders
5. Aviso de transparência visível

## Entrega

Plano **completo** em um ciclo — validator já existe do MVP; este plano adiciona camada afiliado sem quebrar lojas genéricas.

## Referências

- [ADR 0004](../adr/0004-brazil-marketplace-priority.md)
- [ADR 0008](../adr/0008-wishlist-open-url-policy.md)
- [Wishlist URL security](../guidelines/wishlist-url-security.md)
- [Git workflow](../guidelines/git-workflow.md)
