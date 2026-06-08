# Princípios de UX — Juntos

Diretrizes visuais e de interação para toda a plataforma. Complementam [filosofia de produto](product-philosophy.md) e [UX de monetização](monetization-ux.md).

## O produto deve transmitir

| Qualidade | Na prática |
|-----------|------------|
| **Welcoming** | Tom caloroso; onboarding acolhedor, não burocrático |
| **Emotional** | Celebra conexão e tradição; copy humano, não transactional |
| **Modern** | Visual atual; tipografia e espaçamento generosos |
| **Elegant** | Interações suaves; sem elementos desnecessários |
| **Calm** | Interface quieta; hierarquia clara; poucas decisões por tela |
| **Easy** | Mobile-first; fluxos curtos; feedback imediato |

## O produto deve evitar

- Aparência **corporativa** ( dashboards frios, jargão enterprise )
- Aparência **infantil** ( ilustrações excessivas, cores berrantes "festa genérica" )
- **Feature overload** — especialmente no MVP
- Interfaces **visualmente ruidosas** — badges, banners, gradientes competindo por atenção

## Mobile-first (não negociável)

- Projetar telas primeiro para viewport estreita
- Touch targets adequados; formulários enxutos
- Criação de evento completa em poucos minutos no celular
- Testar fluxos críticos em dispositivo real antes de ship

## Posicionamento visual

Inspirar-se em experiências **familiares e sociais modernas**, não em:

- Ferramentas corporativas frias
- Geradores de Amigo Secreto datados

### Mensagens de marca (referência)

- "Together, even when apart."
- "Celebrate with the people who matter."

## Fluxos críticos — padrões

| Fluxo | Meta |
|-------|------|
| Criar evento | Mínimo de campos; progresso óbvio |
| Convidar | Link copiável + email; um toque |
| RSVP | Confirmação em uma tela |
| Wishlist | Colar link; opcionais recolhidos |
| Ver sorteio | Claro para o participante; anonimato preservado |

## Checklist de review de UI

- [ ] Funciona bem em 375px de largura?
- [ ] Há mais de uma ação primária competindo na tela?
- [ ] Copy soa humano ou "SaaS"?
- [ ] Novo usuário entende o próximo passo sem tutorial?

## Referências

- [Context — Project Overview](../context/juntos-project-overview.md)
- [Filosofia de produto](product-philosophy.md)
- [ADR 0006 — Escopo MVP](../adr/0006-mvp-product-scope.md)
