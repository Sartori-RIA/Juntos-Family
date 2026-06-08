# UX de monetização

Guidelines para implementação de receita (afiliados e premium) sem comprometer a identidade do produto.

## Princípios

### 1. Invisível no happy path

A transformação de URL em link de afiliado acontece **no servidor**, sem UI extra no fluxo de adicionar item. O usuário cola o link; o sistema cuida do resto.

### 2. Nunca spammy

Proibido no MVP e além:

- Banners promocionais em wishlists
- Pop-ups de "compre agora"
- Badges agressivos ("OFERTA", "COMPRE")
- Reordenação de itens por comissão
- Sugestões de produto não solicitadas

### 3. Nunca ad-driven

Wishlist não é espaço publicitário. Itens vêm **somente** do usuário dono da lista (MVP). Curadoria algorítmica fica fora do escopo inicial.

### 4. Conveniência > conversão

O objetivo UX é ajudar quem vai comprar o presente a abrir o produto certo — não maximizar cliques a qualquer custo.

## Padrões de interface (MVP)

| Elemento | Diretriz |
|----------|----------|
| Link do item | Texto do usuário ou título opcional; abre URL afiliada em nova aba |
| Adicionar item | Campo URL + opcionais (faixa de preço, notas); sem wizard comercial |
| Lista de itens | Ordem definida pelo usuário; sem destaque pago |
| Erro URL inválida | Mensagem clara, tom neutro, sem upsell |

## Tom de voz

- Neutro e informativo em erros e avisos
- Evitar linguagem de vendas ("aproveite", "imperdível")
- Manter tom caloroso do restante do app em copy social

## Premium (futuro)

Quando assinatura existir:

- Separar visualmente benefícios premium de monetização por afiliado
- Usuário free **não** deve sentir que wishlist é "versão degradada"
- Afiliados sustentam free; premium adiciona **poder**, não **acesso básico**

## Checklist antes de ship

- [ ] Fluxo testado sem elementos que pareçam anúncio
- [ ] Aviso de transparência presente (ver [affiliate-transparency.md](affiliate-transparency.md))
- [ ] Links abrem marketplace externo (sem iframe/checkout interno)
- [ ] Nenhum tracking invasivo além do necessário para afiliados

## Referências

- [Filosofia de produto](product-philosophy.md)
- [Transparência de afiliados](affiliate-transparency.md)
- [ADR 0001](../adr/0001-affiliate-monetization-strategy.md)
