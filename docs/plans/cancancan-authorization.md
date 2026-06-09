# Plano — Autorização com CanCanCan

**Status:** em progresso  
**Prioridade:** P1  
**Depende de:** [MVP Produto](./mvp-product.md)  
**Branch:** `feature/cancancan-authorization` _(Fases A–D em `main`; Fase E em andamento)_

Plano para substituir checagens manuais (`current_user.events`) por **CanCanCan**, garantindo que convidados e participantes vejam apenas o que lhes cabe.

> **Progresso:** Fases A–D entregues (Organizer + Guest + Invitee logado). Fase E (hardening contínuo) parcial — `can?` nas views de evento.  
> **Referência:** [ADR 0010](../adr/0010-cancancan-authorization.md)

---

## Problema hoje

| Fluxo | Auth atual | Risco |
|-------|------------|-------|
| Organizador (`User`) | `current_user.events.find` | OK para CRUD de evento |
| Convidado (`/invites/:token`) | Só token na URL | OK para RSVP/wishlist própria |
| Usuário logado convidado | **Não modelado** | Pode criar eventos, não vê convites ligados ao email |
| Pós-sorteio | Token + assignment | Participante vê só o sorteado — OK |
| API futura / URLs adivinhadas | Sem policy central | Risco de IDOR se rotas crescerem |

Hoje a segurança de convidados depende de **rotas públicas com token** e de o organizador usar apenas `/events`. Não há papel explícito de “participante logado”.

---

## Papéis (abilities)

```
┌─────────────┐     owns      ┌───────┐     has many    ┌─────────────┐
│   Guest     │── token ─────▶│ Event │◀── organizes ──│ Organizer   │
│ (sem login) │               │       │                 │ (User)      │
└─────────────┘               └───┬───┘                 └─────────────┘
                                  │
                            ┌─────▼─────┐
                            │Participant│
                            └───────────┘
                                  ▲
                                  │ email match (futuro)
                            ┌─────┴─────┐
                            │  Invitee  │
                            │ (User)    │
                            └───────────┘
```

| Papel | Identificação | Escopo |
|-------|---------------|--------|
| **Guest** | `invite_token` em params | Próprio RSVP, wishlist, assignment |
| **Invitee** | `User` + `Participant.user_id` ou email | Igual guest + dashboard “meus convites” |
| **Organizer** | `event.user_id == current_user.id` | CRUD evento, participantes, sorteio, exclusões |

---

## Matriz de permissões

| Recurso | Guest (token) | Invitee (User) | Organizer |
|---------|---------------|----------------|-----------|
| `Event` read (detalhes públicos) | via convite | convites vinculados | próprios |
| `Event` create/update/destroy | — | — | ✓ |
| `Participant` CRUD | — | — | ✓ |
| `Participant` RSVP | próprio | próprio | — |
| `Wishlist` / `WishlistItem` | própria | própria | — |
| Ver wishlist do sorteado | se giver | se giver | — |
| `Draw` / sorteio | — | — | ✓ |
| `DrawExclusion` | — | — | ✓ |
| Lista participantes c/ emails | — | — | ✓ |
| Ver assignment de outro | — | — | — |

**Regra de ouro:** convidado **nunca** vê lista de participantes, emails alheios, exclusões ou painel do organizador.

---

## Implementação proposta

### Fase A — Gem e base

```ruby
# Gemfile
gem "cancancan"

# app/models/ability.rb
class Ability
  include CanCan::Ability

  def initialize(user, participant: nil)
    @participant = participant # convite via token (Guest)

    if user.nil? && participant
      guest_abilities(participant)
    elsif user
      organizer_abilities(user)
      invitee_abilities(user)
    end
  end
end
```

```ruby
# ApplicationController
check_authorization unless: :devise_controller?
rescue_from CanCan::AccessDenied do
  redirect_to root_path, alert: t("errors.authorization.denied")
end
```

### Fase B — Controllers

| Controller | `authorize!` / `load_and_authorize_resource` |
|------------|---------------------------------------------|
| `EventsController` | `:manage` se `event.user == current_user` |
| `Events::ParticipantsController` | through `@event` |
| `Events::DrawsController` | `:create` on `@event` |
| `Events::DrawExclusionsController` | through `@event` |
| `InvitesController` | `authorize! :read, @participant` (token) |
| `InviteWishlistItemsController` | `authorize! :update, @participant.wishlist` |

Remover `current_user.events.find_by` duplicado — centralizar em `Ability` + `accessible_by`.

### Fase C — Guest via token (sem User)

`InvitesController` define contexto:

```ruby
before_action :set_participant_from_token
authorize! :read, @participant, message: t("invites.not_found")
```

`Ability#guest_abilities`:

```ruby
can :read, Participant, id: participant.id
can :update, Participant, id: participant.id # RSVP
can :manage, Wishlist, participant_id: participant.id
can :read, Wishlist, id: receiver_wishlist_id # só após sorteio, via assignment
```

Assignment: custom action `:read_assignment` validando `draw.completed?` e `assignment.giver_id == participant.id`.

### Fase D — Invitee logado (growth loop)

- Ao login, `Participant.where(email: user.email, user_id: nil)` → opcional `link_to_user!`
- Dashboard `/invites` (autenticado): eventos onde é participante
- `can :read, Event, id: participant.event_id` **sem** `:manage`
- Não mostrar rotas de organizador no header se não tiver eventos próprios

### Fase E — Views e defesa em profundidade

- Esconder botões com `can?(:update, @event)` (CanCanCan view helpers)
- Specs de request: convidado A não acessa token B
- Specs: user B não edita evento de user A
- Brakeman + review IDOR em cada PR

---

## Ordem de entrega

1. **A + B** — Organizer (substituir checagens atuais) — menor risco, maior ganho
2. **C** — Formalizar guest/token no Ability
3. **D** — Invitee dashboard (pós-validação MVP)
4. **E** — Hardening contínuo

Estimativa: **A+B ≈ 1 PR**, **C ≈ 1 PR**, **D ≈ 1 PR**.

---

## Testes obrigatórios

```ruby
# spec/models/ability_spec.rb
# spec/requests/authorization/events_spec.rb
# spec/requests/authorization/invites_spec.rb
```

Cenários mínimos:

- Organizador acessa seu evento ✓
- Outro user no `/events/:id` ✗
- Token válido no convite ✓
- Token inválido ✗
- Token A não mostra assignment de B ✓
- Participante não acessa `POST /events/:id/draw` ✗

---

## Fora de escopo inicial

- Admin / superuser
- Co-organizador
- Permissões por equipe (empresa)
- OAuth / SSO roles

---

## Referências

- [CanCanCan wiki](https://github.com/CanCanCommunity/cancancan)
- [stack-preferences.md](../guidelines/stack-preferences.md)
- [ADR 0010](../adr/0010-cancancan-authorization.md)
