# ADR 0006 — Escopo do MVP de produto

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto

## Contexto

O Juntos evoluiu de "gerador de Amigo Secreto" para plataforma de eventos sociais privados. O MVP deve provar valor em simplicidade, experiência mobile e crescimento orgânico via convites — sem overengineering.

## Decisão

### In scope — MVP

#### Eventos

- Criar evento: título, descrição opcional, data, capa opcional

#### Participantes

- Adicionar participantes
- Convite via link compartilhável
- Convite via email
- Confirmação RSVP

#### Sorteio (Amigo Secreto)

- Sorteio aleatório automático
- Anonimato do sorteio
- Restrições: não sortear a si mesmo, casais excluídos, exclusões customizadas

#### Wishlists

- **Wishlist pessoal por participante** (não por evento global)
- Links externos de **qualquer loja**, sujeitos a validação de segurança ([ADR 0008](0008-wishlist-open-url-policy.md))
- Faixa de preço opcional

#### Comunicação

- Emails automatizados
- Lembretes
- Notificações básicas

#### UX

- Mobile-first
- Fluxo rápido; criar evento em poucos minutos

### Out of scope — MVP

- Fotos de evento, álbuns, mensagens, histórico/memórias
- Tipos de evento além do fluxo base (aniversários etc. como labels futuros)
- Premium, temas, branding, múltiplos eventos simultâneos
- Integrações WhatsApp, Telegram, Discord, calendário
- Monetização ativa (freemium, afiliados) — ver [ADR 0007](0007-free-during-validation.md)
- Product preview cards em wishlist
- Transformação de URLs em links de afiliado (pós-validação)

### Modelo de domínio (referência)

```
Event
  has_many :participants
  has_one  :draw (sorteio)

Participant
  belongs_to :event
  has_one    :wishlist
  has_many   :draw_exclusions (custom)

Wishlist
  belongs_to :participant
  has_many   :wishlist_items

WishlistItem
  belongs_to :wishlist
  # url, price_min, price_max, notes
```

Visibilidade da wishlist: acessível a participantes do **mesmo evento** (para quem comprou o sorteio ver desejos do sorteado). Detalhes de autorização na implementação.

## Consequências

### Positivas

- Escopo fatiado e entregável rapidamente
- Wishlist resolvida: pessoal por participante, contextualizada no evento
- Métrica principal clara: convites por evento / crescimento orgânico

### Negativas

- Sazonalidade (Nov/Dez) — mitigar depois com tipos de evento recorrentes
- Sem receita no MVP — depende de validação primeiro

## Critérios de saída do MVP

- [ ] Organizador cria evento e convida participantes em < 5 min
- [ ] Participantes confirmam RSVP via link ou email
- [ ] Sorteio executado com restrições respeitadas
- [ ] Participante mantém wishlist pessoal com links de lojas diversas (URLs validadas)
- [ ] Emails de convite e lembrete funcionando
- [ ] Experiência usable em mobile

## Referências

- [Context — Project Overview](../context/juntos-project-overview.md)
- [Plano — MVP Produto](../plans/01-mvp-product.md)
- [ADR 0008 — URLs abertas](0008-wishlist-open-url-policy.md)
