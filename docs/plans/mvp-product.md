# Plano — MVP Produto (Juntos)

Plano de implementação do MVP completo conforme [context/juntos-project-overview.md](../context/juntos-project-overview.md) e [ADR 0006](../adr/0006-mvp-product-scope.md).

> **Monetização:** MVP gratuito — [ADR 0007](../adr/0007-free-during-validation.md).  
> **Entregas:** cada fase deve ser concluída por inteiro antes da próxima — [git-workflow.md](../guidelines/git-workflow.md).

## Objetivo

Lançar versão funcional rapidamente para validar demanda, compartilhamento, UX e crescimento orgânico.

## Métricas de sucesso

| Prioridade | Métrica |
|------------|---------|
| Primária | Convites enviados por evento |
| Primária | Crescimento orgânico de usuários |
| Secundária | Eventos criados |
| Secundária | Sorteios concluídos |
| Secundária | Retenção sazonal / usuários retornando |

---

## Fase 1 — Fundação

### Infra & app base

- [x] Rails 8 app inicializado
- [ ] TailwindCSS configurado
- [ ] Layout base mobile-first (header, flash, navegação mínima)
- [ ] Autenticação leve (considerar magic link / OAuth futuro; email+senha ou só convite no MVP)
- [ ] Active Storage para capa de evento
- [ ] Solid Queue + mailer (Resend/Postmark/SES)

### Modelos core

```
User          # organizador e/ou participante autenticado
Event         # title, description, date, cover
Participant   # event_id, user_id (nullable), name, email, rsvp_status
```

**Entregáveis:** migrations, models, associações, factories/fixtures básicos.

---

## Fase 2 — Eventos

- [ ] CRUD evento (organizador)
- [ ] Formulário enxuto: título, descrição, data, capa
- [ ] Dashboard "meus eventos"
- [ ] Políticas de autorização (só organizador edita)

---

## Fase 3 — Participantes & convites

- [ ] Adicionar participante (nome, email)
- [ ] Link compartilhável de convite (token único)
- [ ] Email de convite (mailer + job)
- [ ] Fluxo RSVP (confirmar / recusar / talvez)
- [ ] Lista de participantes com status

**Growth loop:** cada convite = potencial novo usuário.

---

## Fase 4 — Sorteio (Amigo Secreto)

### Serviço de sorteio

```
app/services/draw/
  assignment_generator.rb   # gera permutação válida
  exclusion_rules.rb        # self, couples, custom
```

- [ ] Model `Draw` + `DrawAssignment` (giver → receiver, encrypted ou access-controlled)
- [ ] Regras: não sortear a si mesmo
- [ ] Regras: casais (par de participant_ids excluídos mutuamente)
- [ ] Exclusões customizadas por participante
- [ ] UI: organizador dispara sorteio quando RSVPs ok
- [ ] UI: participante vê apenas seu sorteado (anonimato)
- [ ] Email notify pós-sorteio

**Edge cases:** número ímpar de participantes OK; impossibilidade de sorteio válido → erro claro.

---

## Fase 5 — Wishlists

- [ ] `Wishlist` belongs_to `Participant`
- [ ] `WishlistItem`: url, price_min, price_max, notes
- [ ] `Wishlist::UrlSafetyValidator` — qualquer loja HTTPS segura ([guideline](../guidelines/wishlist-url-security.md), [ADR 0008](../adr/0008-wishlist-open-url-policy.md))
- [ ] UI: participante edita sua lista
- [ ] UI: quem sorteou X vê wishlist de X (após sorteio, dentro do evento)
- [ ] Links com `rel="noopener noreferrer nofollow"`; sem redirect proxy

**Nota:** URLs armazenadas como originais — sem afiliados nesta fase. Afiliado só em ML/Shopee/Amazon BR depois.

Plano de afiliados (fase posterior): [wishlist-affiliate-mvp.md](wishlist-affiliate-mvp.md)

---

## Fase 6 — Comunicação

- [ ] Mailers: convite, RSVP reminder, sorteio realizado, lembrete de evento
- [ ] Jobs agendados (Solid Queue / recurring.yml)
- [ ] Notificações in-app básicas (flash ou badge simples)

---

## Fase 7 — Polish & launch

- [ ] Revisão UX mobile em fluxos críticos
- [ ] Empty states e error states humanos
- [ ] SEO mínimo / meta tags
- [ ] Deploy Kamal + Postgres produção
- [ ] Monitoramento básico (health check, error reporting)

---

## Fora de escopo (MVP)

Ver [ADR 0006](../adr/0006-mvp-product-scope.md) e [future-enhancements.md](future-enhancements.md).

---

## Riscos

| Risco | Mitigação |
|-------|-----------|
| Sazonalidade (Nov/Dez) | Roadmap pós-MVP: aniversários, eventos recorrentes |
| Sorteio impossível | Algoritmo com retry + mensagem ao organizador |
| Spam de convites | Rate limit email; opt-out |

---

## Sequência sugerida de desenvolvimento

```
Fase 1 → 2 → 3 → 5 (wishlist paralela à 4) → 4 → 6 → 7
```

Wishlist pode ser desenvolvida em paralelo ao sorteio — dependências fracas até integração "ver wishlist do sorteado".

---

## Referências

- [Context — Overview](../context/juntos-project-overview.md)
- [ADR 0005 — Monolith](../adr/0005-rails-monolith-architecture.md)
- [ADR 0006 — Escopo](../adr/0006-mvp-product-scope.md)
- [ADR 0007 — Gratuito](../adr/0007-free-during-validation.md)
- [UX Principles](../guidelines/ux-principles.md)
