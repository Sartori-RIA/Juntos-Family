# Plano — Painel Admin e Analytics de Plataforma

**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [MVP Produto](./mvp-product.md), deploy de validação, ADR admin  
**Branch:** `feature/admin-analytics`

Tela interna para acompanhar crescimento, uso e distribuição geográfica do Juntos durante e após a fase de validação.

> **Relacionado:** [juntos-project-overview.md](../context/juntos-project-overview.md) (métricas), [future-enhancements.md](future-enhancements.md), [cancancan-authorization.md](cancancan-authorization.md)  
> **ADR necessário:** sim — coleta de dados, retenção e acesso admin (antes da Fase 2)

---

## Objetivo

Dar visibilidade operacional sobre:

| Área | Perguntas que o admin responde |
|------|--------------------------------|
| **Usuários** | Quantos cadastros? Crescimento diário/semanal? |
| **Ativos** | Quantos voltam? DAU / WAU / MAU? |
| **Uso do produto** | Eventos criados, convites enviados, sorteios concluídos, wishlists preenchidas |
| **Países** | De onde vêm organizadores e convidados? |
| **Acessos** | Tráfego por rota, convites abertos, picos sazonais |

Público: **equipe interna** (fundadores / ops). Não é dashboard para organizadores de evento.

---

## Estado atual (MVP)

| Dado | Disponível hoje | Limitação |
|------|-----------------|-----------|
| Contagem de `User`, `Event`, `Participant`, `Draw` | Sim (SQL / console) | Sem UI, sem histórico |
| Convites enviados | Indireto (`SendInvitationJob` / mailers) | Sem contador persistido |
| Último login | Não | Devise `:trackable` desligado |
| País / região | Não | Sem campo em `User` nem geolocalização |
| Page views / sessões | Não | Sem instrumentação |
| Papel admin | Não | CanCanCan só Organizer + Guest |

---

## Definições de métricas

### Usuários

| Métrica | Definição |
|---------|-----------|
| **Total cadastrados** | `User.count` |
| **Novos (período)** | `User` com `created_at` no intervalo |
| **Organizadores ativos** | Usuários com ≥ 1 evento criado no período |
| **Taxa de ativação** | % de cadastros que criaram ≥ 1 evento em 7 dias |

### Ativos

| Métrica | Definição |
|---------|-----------|
| **DAU** | Usuários com ≥ 1 request autenticado ou ação rastreada em 24 h |
| **WAU / MAU** | Mesma lógica em 7 / 30 dias |
| **Convidados ativos** | Participantes que abriram link de convite ou atualizaram RSVP/wishlist no período |
| **Retorno sazonal** | Usuário que criou evento no Natal anterior e voltou no ano seguinte |

> Convidados sem login entram em **“convidados ativos”** via token (`/invites/:token`), não em DAU de `User`.

### Uso da plataforma

| Métrica | Fonte proposta |
|---------|----------------|
| Eventos criados | `Event` |
| Participantes por evento (média / mediana) | `Participant` |
| Convites enviados | contador em `participants.invite_sent_at` ou tabela `platform_events` |
| RSVPs respondidos | `Participant` com `rsvp_status != pending` |
| Sorteios concluídos | `Draw` com `completed_at` presente |
| Itens de wishlist | `WishlistItem` |
| Taxa convite → abertura | convites enviados vs. `invite_opened` (evento de analytics) |

Alinhado às métricas primárias do overview: **convites por evento** e **crescimento orgânico**.

### Países e locale

| Métrica | Fonte proposta |
|---------|----------------|
| País do organizador | `users.country_code` (perfil ou inferido) |
| País do acesso | GeoIP no request (admin + agregados) |
| Locale preferido | `I18n.locale` por sessão / `users.preferred_locale` |
| Mapa / ranking | Top 10 países por cadastros e por sessões |

Prioridade inicial: **Brasil + mercados da i18n** (pt-BR, en, es) — ver [ADR 0004](../adr/0004-brazil-marketplace-priority.md).

### Acessos

| Métrica | Definição |
|---------|-----------|
| Page views (agregado) | Contagem por path + dia (sem PII na UI) |
| Rotas principais | `/`, `/events`, `/invites/:token`, auth Devise |
| Horários de pico | Heatmap hora × dia da semana |
| Origem (referrer) | Header `Referer` agregado (opcional Fase 3) |

---

## Arquitetura proposta

### Princípios

1. **Monolith Rails** — consistente com [ADR 0005](../adr/0005-rails-monolith-architecture.md)
2. **Eventos first-party** — tabela própria antes de SaaS externo (Plausible, PostHog, etc.)
3. **Agregados para UI** — dashboard lê snapshots diários, não scan full table em tempo real
4. **LGPD-by-design** — minimizar PII; retenção configurável; sem vender dados

### Opções avaliadas

| Abordagem | Prós | Contras | Recomendação |
|-----------|------|---------|--------------|
| **Custom `/admin`** | Controle total, CanCanCan, i18n próprio | Mais código UI | **Fase 1–2** |
| **Ahoy / ahoy_matey** | Visitas, eventos, UTM | Gem extra, migração | **Fase 2** (acessos) |
| **Blazer + SQL** | Queries ad hoc | Sem UX de produto, expõe SQL | Complemento ops |
| **PostHog / Plausible** | Rápido, funis | Custo, dados fora, cookies | Fase 4 se escala exigir |

---

## Modelo de dados (incremental)

### Fase 1 — Admin + métricas derivadas do domínio

Sem nova gem; queries sobre modelos existentes + campos mínimos:

```ruby
# users
#   admin:boolean, default: false, null: false
#   last_seen_at:datetime          # atualizado em request autenticado
#   preferred_locale:string         # opcional, ex.: "pt-BR"
#   country_code:string, limit: 2   # ISO 3166-1 alpha-2, opcional
```

Índices: `users.admin`, `users.last_seen_at`, `events.created_at`, `participants.created_at`.

### Fase 2 — Event log + agregados diários

```ruby
# platform_events (append-only)
#   name:string          # "invite.sent", "invite.opened", "draw.completed"
#   occurred_at:datetime
#   user_id:bigint, null: true
#   participant_id:bigint, null: true
#   event_id:bigint, null: true
#   properties:jsonb     # ex.: { country_code: "BR", locale: "pt-BR" }
#   request_id:string    # correlação, sem IP na UI

# daily_metrics (1 row por dia, preenchido por job)
#   date:date, unique
#   users_total, users_new, events_new, draws_completed, invites_sent, ...
#   active_users_dau, active_guests_dau
#   countries_json:jsonb   # { "BR": 120, "US": 15, ... }
```

Job: `Admin::AggregateDailyMetricsJob` (Solid Queue, roda 00:05 UTC).

### Fase 3 — Visitas (Ahoy ou equivalente)

- `visits` + `ahoy_events` para funis e paths
- GeoIP via `geocoder` + MaxMind Lite (DB local, sem API key em prod se possível)
- IP **não** exibido no admin; só país agregado

---

## Autorização

Estender CanCanCan (ver [ADR 0010](../adr/0010-cancancan-authorization.md)):

| Papel | Identificação | Escopo |
|-------|---------------|--------|
| **Admin** | `user.admin?` | `:manage, :admin_dashboard`; leitura agregada |
| **Organizer / Guest** | inalterado | **Sem** acesso a `/admin` |

### Promoção a admin — somente console

**Regra de produto:** a plataforma **nunca** cria, promove ou revoga admin. Não há UI, API, rake task, seed nem callback que altere `users.admin`.

| Permitido | Proibido |
|-----------|----------|
| `rails console` em produção/staging (acesso restrito da equipe) | Formulário de cadastro / perfil |
| | Painel `/admin` promover usuário |
| | Rake `admin:promote` |
| | `db/seeds.rb` com `admin: true` |
| | Strong params incluindo `:admin` |

Implementação sugerida:

```ruby
# ability.rb
if user&.admin?
  can :manage, :admin_dashboard
end
```

```ruby
# User — admin não é mass-assignable
# migration: admin:boolean, default: false, null: false
# Não incluir :admin em devise_parameter_sanitizer nem em forms
```

Promover manualmente (exemplo — rodar no console do ambiente alvo):

```ruby
user = User.find_by!(email: "ops@example.com")
user.update_column(:admin, true)  # bypass callbacks; flag só via console
```

Revogar: `user.update_column(:admin, false)` — também só via console.

- Rotas: `namespace :admin` com `before_action :authenticate_user!` + `authorize! :manage, :admin_dashboard`
- Audit log opcional: `admin_access_logs` (quem abriu o painel, quando)

---

## UI do painel (wireframe lógico)

```
/admin
├── Overview (cards + período: 7d / 30d / 90d / YTD)
│   ├── Usuários totais · novos · DAU/WAU/MAU
│   ├── Eventos · sorteios · convites enviados
│   └── Convidados ativos (token)
├── Usuários (/admin/users)
│   ├── Gráfico cadastros/dia
│   ├── Tabela paginada (nome, email, país, último acesso) — só admin
│   └── Filtro: organizador / inativo 30d (badge “admin” somente leitura)
├── Uso (/admin/usage)
│   ├── Funil: evento → participantes → convite → RSVP → sorteio
│   └── Médias por evento
├── Geografia (/admin/geography)
│   ├── Ranking países (organizadores vs. sessões)
│   └── Locale (pt-BR / en / es)
└── Acessos (/admin/traffic)          # Fase 3
    ├── Top paths
    └── Heatmap horário
```

Estilo: reutilizar Tailwind + layout interno simples (sem depender de gem de admin pesada). Mobile **não** prioritário — uso desktop da equipe.

---

## Instrumentação (onde registrar eventos)

| Ação | Evento | Onde |
|------|--------|------|
| Cadastro | `user.registered` | `RegistrationsController#create` |
| Login | `user.signed_in` | Devise callback |
| Evento criado | `event.created` | `EventsController#create` |
| Convite enviado | `invite.sent` | `SendInvitationJob` |
| Convite aberto | `invite.opened` | `InvitesController#show` |
| RSVP atualizado | `rsvp.updated` | `InvitesController#update` |
| Sorteio | `draw.completed` | `Events::DrawsController#create` |
| Item wishlist | `wishlist_item.created` | `InviteWishlistItemsController#create` |

Helper: `PlatformAnalytics.track(name, **context)` — no-op em test; async em prod.

---

## Privacidade e compliance

| Tópica | Decisão proposta |
|--------|------------------|
| **Base legal (LGPD)** | Legítimo interesse operacional + transparência na política de privacidade |
| **IP** | Usado só para inferir país; descartar ou hash após 24 h |
| **PII no admin** | Email visível só para admins; export CSV auditado |
| **Convidados sem conta** | Analytics agregado por `participant_id` / evento, não e-mail na UI de gráficos |
| **Retenção** | `platform_events` 13 meses; agregados diários indefinidos |
| **Cookies** | Fase 1–2 sem cookie de marketing; Ahoy session cookie documentado se Fase 3 |

Documentar na política de privacidade antes de ligar tracking em produção.

---

## Ordem de entrega

| Fase | Entrega | Esforço |
|------|---------|---------|
| **1a** | Campo `admin`, namespace `/admin`, overview com SQL direto (totais + novos 30d) | P |
| **1b** | `last_seen_at`, DAU/WAU/MAU de organizadores | P |
| **1c** | Métricas de produto (eventos, sorteios, participantes, wishlists) | P |
| **2a** | `platform_events` + instrumentação convite/RSVP/sorteio | M |
| **2b** | `daily_metrics` + gráficos (Chartkick ou Stimulus + SVG) | M |
| **2c** | `country_code` / locale + ranking geográfico | M |
| **3** | Ahoy + GeoIP + tela de tráfego | M–G |
| **4** | Export CSV, alertas (email Slack se DAU cai X%), Blazer read-only | G |

**P** = pequeno · **M** = médio · **G** = grande

Recomendação: iniciar **após** estabilizar MVP em produção (Kamal) e corrigir fluxos críticos (ex.: convites).

---

## Testes obrigatórios

- Usuário não-admin → `403` ou redirect em `/admin`
- Admin → overview renderiza contagens corretas (fixtures)
- `PATCH /users` / registro Devise com `admin: true` → flag **ignorada** (permanece `false`)
- Nenhuma rota admin altera `users.admin`
- `PlatformAnalytics.track` → cria `PlatformEvent` com propriedades esperadas
- Job de agregação → idempotente (re-run mesmo dia não duplica)
- Spec de privacidade: resposta JSON/API admin **não** inclui tokens de convite

---

## Referências

- [Métricas de produto](../context/juntos-project-overview.md#important-metrics)
- [CanCanCan — plano de papéis](cancancan-authorization.md)
- [Transparência / LGPD](../guidelines/affiliate-transparency.md)
- [Analytics de receita (futuro)](future-enhancements.md#fase-6--analytics-de-receita) — escopo diferente (afiliados)
