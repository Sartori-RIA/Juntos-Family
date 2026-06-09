# Plano 01 — MVP Produto (Juntos)

**Nº:** 01  
**Arquivo:** `01-mvp-product.md`  
**Status:** completo  
**Prioridade:** P0  
**Depende de:** —  
**Branch:** _(encerrado — entregue em `main`)_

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
- [x] TailwindCSS configurado
- [x] Layout base mobile-first (header, flash, navegação mínima)
- [x] Autenticação leve (email + senha, sessão)
- [x] Active Storage para capa de evento
- [x] Mailer configurado (SMTP via ENV ou file em dev); Solid Queue em produção

### Modelos core

- [x] `User`, `Event`, `Participant` — migrations, models, associações, fixtures, testes

---

## Fase 2 — Eventos

- [x] CRUD evento (organizador)
- [x] Formulário enxuto: título, descrição, data, capa
- [x] Dashboard "meus eventos"
- [x] Políticas de autorização (só organizador edita)

---

## Fase 3 — Participantes & convites

- [x] Adicionar participante (nome, email)
- [x] Link compartilhável de convite (token único)
- [x] Email de convite (mailer + job)
- [x] Fluxo RSVP (confirmar / recusar / talvez)
- [x] Lista de participantes com status

**Growth loop:** cada convite = potencial novo usuário.

---

## Fase 4 — Sorteio (Amigo Secreto)

### Serviço de sorteio

```
app/services/draw/
  assignment_generator.rb   # gera permutação válida
  exclusion_rules.rb        # self, couples, custom
```

- [x] Model `Draw` + `DrawAssignment` (giver → receiver, encrypted ou access-controlled)
- [x] Regras: não sortear a si mesmo
- [x] Regras: casais (par de participant_ids excluídos mutuamente)
- [x] Exclusões customizadas por participante
- [x] UI: organizador dispara sorteio quando RSVPs ok
- [x] UI: participante vê apenas seu sorteado (anonimato)
- [x] Email notify pós-sorteio

**Edge cases:** número ímpar de participantes OK; impossibilidade de sorteio válido → erro claro.

---

## Fase 5 — Wishlists

- [x] `Wishlist` belongs_to `Participant`
- [x] `WishlistItem`: url, price_min, price_max, notes
- [x] `Wishlists::UrlSafetyValidator` — qualquer loja HTTPS segura ([guideline](../guidelines/wishlist-url-security.md), [ADR 0008](../adr/0008-wishlist-open-url-policy.md))
- [x] UI: participante edita sua lista
- [x] UI: quem sorteou X vê wishlist de X (após sorteio, dentro do evento)
- [x] Links com `rel="noopener noreferrer nofollow"`; sem redirect proxy

**Retrabalho planejado ([09 — Wishlist flexível](09-wishlist-flexibility/README.md)):** URL opcional (loja física) + teto por presente no evento.

**Nota:** URLs armazenadas como originais — sem afiliados nesta fase. Afiliado só em ML/Shopee/Amazon BR depois.

Plano de afiliados (fase posterior): [08-wishlist-affiliate-mvp.md](08-wishlist-affiliate-mvp.md)

---

## Fase 6 — Comunicação

- [x] Mailers: convite, RSVP reminder, sorteio realizado, lembrete de evento
- [x] Jobs agendados (Solid Queue / recurring.yml)
- [x] Notificações in-app básicas (flash ou badge simples)

---

## Fase 7 — Polish & launch

- [x] Revisão UX mobile em fluxos críticos
- [x] Empty states e error states humanos
- [x] SEO mínimo / meta tags
- [x] Deploy Kamal + Postgres produção
- [x] Monitoramento básico (health check, error reporting)

---

## Fora de escopo (MVP)

Ver [ADR 0006](../adr/0006-mvp-product-scope.md) e [99-future-enhancements.md](99-future-enhancements.md).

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
