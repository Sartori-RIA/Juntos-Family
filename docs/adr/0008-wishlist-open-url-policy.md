# ADR 0008 — Wishlist aceita qualquer loja com validação de segurança

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto / Engenharia

## Contexto

Restringir wishlist a três marketplaces (Amazon, Mercado Livre, Shopee) frustra usuários que compram em Magalu, Americanas, lojas locais ou sites internacionais. Ao mesmo tempo, URLs user-generated são vetor clássico de phishing, malware e abuso (ex.: links para `.sh`, executáveis, `javascript:`).

Precisamos de política clara: **aberta para lojas**, **fechada para conteúdo perigoso**.

## Decisão

### Aceitação de URLs (MVP e além)

- Usuário pode adicionar link de **qualquer loja ou site de produto** que passe na validação de segurança
- **Não** rejeitar domínio só por não estar na lista de afiliados
- Afiliados aplicam-se **apenas** a marketplaces com programa configurado ([ADR 0004](0004-brazil-marketplace-priority.md)); demais URLs são armazenadas e exibidas como informadas (normalizadas)

### Itens sem URL (emenda 2026-06-08)

- Link **não é obrigatório** — casos de loja física ou desejo sem página online
- Item deve ter **URL segura** ou **`description`** textual (produto + onde comprar)
- Validador de URL **não roda** quando `url` está em branco
- Implementação: [plano 09a](../plans/09-wishlist-flexibility/09a-optional-url-store-items.md)

### Validação obrigatória (quando há URL)

Toda URL informada passa por validador antes de persistir:

1. Esquema `http`/`https` apenas
2. Host público — sem localhost, IPs privados ou link-local
3. Bloqueio de extensões perigosas no path (`.sh`, `.exe`, `.bat`, etc.)
4. Limite de tamanho; sem credenciais embutidas
5. Sem fetch/execução server-side da URL no MVP

Detalhes de implementação: [guidelines/wishlist-url-security.md](../guidelines/wishlist-url-security.md)

### Renderização

Links externos com `target="_blank"`, `rel="noopener noreferrer nofollow"`. Sem proxy/redirect genérico pelo Juntos.

### Separação de concerns

| Concern | Escopo |
|---------|--------|
| **Aceitar URL na wishlist** | Qualquer loja segura |
| **Monetizar via afiliado** | Só ML, Shopee, Amazon BR (pós-validação produto) |

## Consequências

### Positivas

- UX inclusiva; usuários usam lojas habituais
- Superfície de ataque reduzida via validação + no server-side fetch
- Afiliados permanecem opcionais por marketplace

### Negativas

- Validador precisa manutenção (novos padrões de abuse)
- Phishing em domínios legítimos de aparência (`https://mercad0livre.com.br`) — mitigação parcial; educação + report futuro
- HTTP permitido (se habilitado) — menor segurança para quem clica

## Critérios de aceite

- [ ] URL de loja genérica (ex.: Magalu) salva e exibida
- [ ] Item só com descrição (loja física) salvo sem URL
- [ ] `javascript:`, `.sh`, localhost rejeitados com mensagem clara
- [ ] Testes automatizados para casos aceitos e bloqueados
- [ ] ADR 0004 entendido como escopo de **afiliado**, não de whitelist de domínio

## Referências

- [Wishlist URL security](../guidelines/wishlist-url-security.md)
- [ADR 0004 — Afiliados Brasil](0004-brazil-marketplace-priority.md)
- [ADR 0006 — MVP produto](0006-mvp-product-scope.md)
