# ADR 0001 — Monetização via programa de afiliados em wishlists

**Status:** Aceito (implementação pós-validação)  
**Data:** 2026-06-08  
**Autores:** Produto / Engenharia

> **Timeline:** Não faz parte do MVP de validação. Ver [ADR 0007 — Gratuito durante validação](0007-free-during-validation.md).

## Contexto

O Juntos precisa de uma fonte de receita sustentável que não dependa exclusivamente de assinaturas ou monetização agressiva. Usuários já adicionam links de produtos em wishlists para facilitar compras de presentes por familiares e amigos — comportamento natural alinhado com o propósito social da plataforma.

Integrar links de afiliado nesse fluxo existente permite capturar comissões sem transformar o produto em marketplace ou experiência publicitária.

Ver também: [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)

## Decisão

Adotar **monetização via afiliados em wishlists** como uma das estratégias centrais de receita:

1. Usuários colam URLs de produtos de marketplaces suportados na wishlist
2. O sistema detecta o marketplace e transforma a URL em link de afiliado
3. Participantes compram normalmente; o Juntos recebe comissão sobre compras concluídas
4. O processo deve ser **transparente mas discreto** — invisível para a maioria dos usuários no fluxo principal

## Consequências

### Positivas

- Receita escala com uso orgânico da plataforma (especialmente em datas comemorativas)
- Reduz pressão sobre pricing de assinatura
- Mantém tier gratuito atrativo
- Alinha monetização com comportamento real do usuário

### Negativas / Riscos

- Dependência de programas de afiliados de terceiros (termos, taxas, disponibilidade)
- Necessidade de conformidade legal e transparência (LGPD, disclosure)
- Risco de percepção negativa se implementação parecer "venda disfarçada"

### Trade-offs aceitos

- **Não** construir integrações profundas de ecommerce no MVP — apenas detecção de domínio + injeção de parâmetros de afiliado
- **Não** exibir banners, pop-ups ou CTAs comerciais agressivos
- Preview de produto (imagem, preço) fica **fora** do escopo MVP

## Referências

- [ADR 0003 — Escopo MVP](0003-wishlist-mvp-scope.md)
- [Guideline — UX de monetização](../guidelines/monetization-ux.md)
- [Plano — MVP Wishlist](../plans/08-wishlist-affiliate-mvp.md)
