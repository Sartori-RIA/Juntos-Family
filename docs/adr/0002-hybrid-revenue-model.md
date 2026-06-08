# ADR 0002 — Modelo híbrido de receita (afiliados + premium)

**Status:** Aceito (implementação pós-validação)  
**Data:** 2026-06-08  
**Autores:** Produto

> **Timeline:** Freemium e premium entram após validação do produto. Ver [ADR 0007](0007-free-during-validation.md).

## Contexto

Assinaturas puras criam barreira de entrada e pressionam usuários casuais. Afiliados sozinhos podem não cobrir custos de power users que consomem mais recursos. Um modelo híbrido equilibra acessibilidade e sustentabilidade.

## Decisão

Adotar **modelo híbrido de receita** com duas fontes complementares:

| Fonte | Público-alvo | Papel |
|-------|--------------|-------|
| Comissões de afiliados | Base gratuita / usuários casuais | Sustenta tier free; escala com engajamento |
| Assinatura premium (opcional) | Power users / organizadores frequentes | Recursos avançados de eventos e personalização |

### Premium — escopo inicial (referência, não MVP imediato)

- Customização avançada de eventos
- Múltiplos eventos simultâneos
- Temas premium
- Exclusões avançadas
- Memórias / álbuns históricos
- Branding de eventos

Afiliados **não substituem** premium; cada fonte serve perfis diferentes de usuário.

## Consequências

### Positivas

- Free tier permanece viável economicamente
- Premium captura valor de quem precisa de mais controle
- Diversificação reduz risco de dependência de uma única fonte

### Negativas

- Dois sistemas de billing/monetização para operar ao longo do tempo
- Necessidade de comunicar claramente o que é free vs premium sem confundir com afiliados

## Referências

- [ADR 0001 — Estratégia de afiliados](0001-affiliate-monetization-strategy.md)
- [context/affiliate-wishlist-monetization.md](../context/affiliate-wishlist-monetization.md)
