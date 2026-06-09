# ADR 0003 — Escopo do MVP de wishlist com afiliados

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto / Engenharia

## Contexto

Precisamos entregar valor rápido (wishlist funcional + monetização via afiliado) sem over-engineering. Integrações complexas de ecommerce, scraping ou APIs de catálogo atrasam o lançamento sem provar hipótese de receita.

## Decisão

### In scope — MVP

**Usuário pode:**

- Adicionar itens à wishlist
- Colar URL externa de produto
- Opcionalmente definir faixa de preço
- Opcionalmente adicionar notas

**Sistema deve:**

- Detectar domínio do marketplace
- Gerar URL de afiliado (injeção de parâmetros)
- Normalizar e persistir URL de afiliado
- Renderizar link na wishlist (sem preview rico no MVP)

### Out of scope — MVP

- Product preview cards (imagem, título, preço estimado)
- Gift suggestions / curadoria por interesses
- Categorias, prioridades, "most wanted"
- Integrações profundas com APIs de marketplace
- Scraping de metadados de produto
- Checkout ou carrinho dentro do Juntos

## Consequências

### Positivas

- Time-to-market curto
- Superfície de ataque reduzida (segurança, compliance)
- Validação de receita antes de investir em previews e sugestões

### Negativas

- UX menos rica até fase 2 (links "crus" vs cards visuais)
- Menor conversão potencial sem preview de preço/imagem

## Critérios de saída do MVP

- [ ] Usuário adiciona item com URL de loja válida (qualquer domínio seguro)
- [ ] URL armazenada é versão afiliada quando marketplace suportado; senão, original normalizada
- [ ] Visitante da wishlist abre link e completa fluxo de compra no marketplace
- [ ] Aviso de transparência visível conforme guideline
- [ ] URLs maliciosas ou inválidas rejeitadas ([guidelines/wishlist-url-security.md](../guidelines/wishlist-url-security.md))

## Referências

- [ADR 0008 — URLs abertas](0008-wishlist-open-url-policy.md)
- [Plano — MVP](../plans/08-wishlist-affiliate-mvp.md)
