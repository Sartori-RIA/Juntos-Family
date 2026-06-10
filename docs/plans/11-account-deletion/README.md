# Plano 11 — Exclusão de conta _(épico)_

**Nº:** 11  
**Arquivo:** `11-account-deletion/README.md`  
**Status:** completo  
**Prioridade:** P1  
**Depende de:** [01 — MVP Produto](../01-mvp-product.md), [04 — Vinculação Google](../04-google-account-linking/README.md), [05 — Meet Calendar](../05-google-meet-calendar-api/README.md)  
**Branch:** `feature/account-deletion`  
**Backlog:** [BL-055](../99-backlog.md)

Permitir que o usuário **exclua permanentemente** a conta em Minha conta, com regras claras de cascata (eventos organizados, participações, integrações Google, analytics).

Alinhado a LGPD — direito ao apagamento. Complementa [BL-042](../99-backlog.md) (termos/privacidade).

---

## Comportamento entregue

| Situação | Comportamento |
|----------|---------------|
| Excluir conta | Minha conta → Zona de perigo → `/account/delete` → `DELETE /account` |
| Cascata | `Users::DeleteAccount` — eventos organizados, OAuth/Calendar, anonimização analytics |
| Google Calendar | `GoogleCalendar::Sync.before_destroy!` por evento antes do destroy |
| Participações convidado | `participants.user_id` → `null`; convite por token permanece |
| Admin | Bloqueado na UI e no serviço |

---

## Sub-planos

| Nº | Entrega | Prioridade | Status |
|----|---------|------------|--------|
| [11a](./11a-deletion-policy-and-service.md) | Política de cascata + `Users::DeleteAccount` | P1 | completo |
| [11b](./11b-delete-account-ui.md) | UI Minha conta + confirmação + specs | P1 | completo |

**Ordem sugerida:** 11a → 11b (UI depende do serviço)

---

## Decisões de produto (épico)

| Decisão | Escolha |
|---------|---------|
| Tipo de exclusão | **Hard delete** — remover PII do `users` e dados vinculados conforme política |
| Eventos organizados | **Apagar todos** (`has_many :events, dependent: :destroy`) — participantes, sorteios, wishlists em cascata |
| Participações (convidado) | **Manter registro** do `Participant`, `user_id` → `null` — convite por token continua; organizador não perde evento |
| Google Calendar / Meet | Antes de apagar cada evento do usuário, chamar `GoogleCalendar::Sync.before_destroy!` (mesmo fluxo do controller) |
| Google OAuth + Calendar tokens | Destruir com o usuário (`user_identities`, `google_calendar_credential`) |
| Analytics | **Anonimizar** — `platform_events.user_id` e `ahoy_* .user_id` → `NULL`; manter agregados sem PII |
| Conta admin | **Bloquear** auto-exclusão na UI; mensagem para contatar suporte |
| Confirmação | Senha atual (conta com senha) **ou** digitar `EXCLUIR` + confirmação Turbo (oauth-only) |
| E-mail pós-exclusão | **Não enviar** (endereço deixa de existir); opcional e-mail *antes* do delete — fora de escopo v1 |
| Período de carência | Sem soft-delete / grace period na v1 |
| Co-organizador | N/A — [BL-032](../99-backlog.md) fora de escopo |

---

## Fora de escopo (épico)

- Exportação de dados (portabilidade LGPD) — backlog futuro
- Exclusão de conta por suporte/admin no painel
- Cancelar exclusão após confirmar
- Notificar organizadores quando convidado exclui conta (participação permanece anônima por e-mail)

---

## Definição de pronto (épico)

- [x] 11a + 11b completos
- [x] Nenhum evento órfão no Google Calendar após exclusão de organizador
- [x] Specs de serviço + request (fluxo feliz e bloqueios)
- [x] Rack::Attack no endpoint de exclusão
- [x] Copy de privacidade em Minha conta + página `/privacy` ([BL-042](../99-backlog.md))

---

## Referências

- `app/models/user.rb` — associações `dependent`
- `app/models/participant.rb` — `dependent: :nullify` no `User`
- `app/services/google_calendar/sync.rb` — `before_destroy!`
- `app/views/devise/registrations/edit.html.erb` — Minha conta
- [04b — Desvincular Google](../04-google-account-linking/04b-google-unlink.md) — padrão de confirmação OAuth
