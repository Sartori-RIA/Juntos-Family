# Checklist IDOR — pull requests

Use em PRs que alterem controllers, rotas ou policies de autorização.

## Antes de mergear

- [ ] Todo recurso mutável passa por `authorize!` ou `load_and_authorize_resource`
- [ ] Escopo de query usa `accessible_by` ou associação do usuário (`current_user.events`, `@participant.wishlist.items`)
- [ ] Rotas públicas com token não expõem IDs de outro participante (wishlist, RSVP, assignment)
- [ ] Views ocultam botões com `can?` / `cannot?` nos fluxos de organizador e convite
- [ ] Specs request cobrem intruso logado e token cruzado nos fluxos tocados
- [ ] `bundle exec brakeman` sem novos alertas em rotas de autorização

## Cenários mínimos (regressão)

| Fluxo | Esperado |
|-------|----------|
| User B em `/events/:id` de A | redirect + denied |
| User B edita/destrói evento de A | denied |
| Token A + item wishlist de B | 404 |
| Token inválido | redirect root |

Referência: [ADR 0010](../adr/0010-cancancan-authorization.md), [plano 02e](../plans/02-cancancan-authorization/02e-authorization-hardening.md).
