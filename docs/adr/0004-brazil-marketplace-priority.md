# ADR 0004 — Prioridade de afiliados Brasil (não whitelist de URLs)

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto

> **Escopo:** Este ADR define onde **transformar** links em afiliados. **Aceitação** de URLs na wishlist é qualquer loja segura — ver [ADR 0008](0008-wishlist-open-url-policy.md).

## Contexto

O Juntos tem foco inicial no público brasileiro. Programas de afiliados, volume de compras de presentes e familiaridade do usuário variam por marketplace. Concentrar esforço de **integração comercial** reduz complexidade e maximiza chance de receita.

## Decisão

Para **transformação automática em link de afiliado** (fase pós-validação), priorizar:

| Marketplace | Domínios esperados (referência) |
|-------------|--------------------------------|
| Mercado Livre | `mercadolivre.com.br`, `produto.mercadolivre.com.br`, … |
| Shopee | `shopee.com.br`, … |
| Amazon Brasil | `amazon.com.br`, … |

Outros domínios **permanecem permitidos na wishlist** ([ADR 0008](0008-wishlist-open-url-policy.md)) — armazenados sem transformação de afiliado.

### Critérios de priorização (registrados)

- Base de usuários brasileira
- Programas de afiliados acessíveis ao Juntos
- Alta frequência de compra de presentes

## Consequências

### Positivas

- Três adaptadores de URL bem testados vs dezenas frágeis
- Alinhamento com LGPD e operação local
- Foco em temporada de presentes (Natal, aniversários)

### Negativas

- Usuários com links internacionais não monetizam no MVP
- Manutenção quando marketplaces alteram formatos de URL/parâmetros de afiliado

## Próximos passos (pré-implementação)

- [ ] Cadastro / credenciais nos programas de afiliado de cada marketplace
- [ ] Documentar formato de parâmetro de afiliado por plataforma (ver plano MVP)
- [x] URLs sem afiliado: original validada ([ADR 0008](0008-wishlist-open-url-policy.md))

## Referências

- [Plano — MVP](../plans/08-wishlist-affiliate-mvp.md)
- [ADR 0008 — URLs abertas](0008-wishlist-open-url-policy.md)
