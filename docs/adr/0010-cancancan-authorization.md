# ADR 0010 — Autorização com CanCanCan

## Status

Aceito (planejado — implementação pós-MVP imediato)

## Contexto

O MVP usa checagens ad hoc (`current_user.events`) para o organizador e **token opaco** (`invite_token`) para convidados. Isso funciona para validação inicial, mas:

- Não há modelo claro de **participante logado** (usuário que recebeu convite e criou conta).
- Permissões espalhadas nos controllers — risco de esquecer checagem em action nova.
- Convidados não devem ver dados de terceiros (emails, lista completa, sorteios alheios, edição de evento).

CanCanCan já está previsto em [stack-preferences.md](../guidelines/stack-preferences.md).

## Decisão

Adotar **CanCanCan** com `Ability` centralizada e três contextos:

1. **Organizer** — `User` dono do `Event`
2. **Guest** — acesso via `invite_token` sem sessão
3. **Invitee** — `User` vinculado a `Participant` (fase posterior)

Convidados (guest/invitee) **nunca** recebem `:manage` em `Event` nem leitura de outros participantes.

## Consequências

### Positivas

- Política única, testável (`spec/models/ability_spec.rb`)
- Views podem esconder ações com `can?`
- Menos IDOR quando novas rotas forem adicionadas

### Negativas

- Curva inicial para guest-without-user (passar `participant` ao `Ability`)
- Migração incremental — manter specs verdes a cada PR

## Alternativas consideradas

| Opção | Motivo rejeição |
|-------|-----------------|
| Pundit | Menos convention-over-config; time já referenciou CanCanCan |
| Manual forever | Não escala; fácil esquecer check |
| Devise roles (rolify) | Overkill — só 2–3 papéis |

## Plano de implementação

Ver [plans/02-cancancan-authorization/README.md](../plans/02-cancancan-authorization/README.md).

## Referências

- [OWASP — Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)
- [CanCanCan](https://github.com/CanCanCommunity/cancancan)
