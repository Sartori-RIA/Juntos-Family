# ADR 0013 — Painel admin e analytics first-party

**Status:** Aceito  
**Data:** 2026-06-09  
**Autores:** Produto / Engenharia

## Contexto

Durante a validação do MVP precisamos saber se há usuários reais usando o produto (cadastros, eventos, convites, sorteios) sem depender de ferramentas externas pagas. Ao mesmo tempo, devemos respeitar LGPD: minimizar PII, agregar dados na UI admin e restringir acesso.

## Decisão

### Acesso admin

- Flag `users.admin` promovida **somente via console/SQL** — nunca em strong params de cadastro
- Autorização CanCanCan: `can :manage, :admin_dashboard` se `user.admin?`
- Namespace `/admin` separado do painel do organizador de evento

### Coleta first-party (`platform_events`)

- Serviço `PlatformAnalytics.track(name, user:, request:, **properties)`
- No-op em testes por padrão (`config.x.platform_analytics_enabled_in_test`)
- Propriedades: IDs de domínio (event_id, participant_id) — **sem** tokens de convite, e-mails ou URLs de wishlist
- `country_code` via header `CF-IPCountry` ou perfil do usuário; `locale` via `I18n.locale`

### Agregados diários (`daily_metrics`)

- Job `Admin::AggregateDailyMetricsJob` (00:05 UTC) idempotente por dia
- UI de tendências lê agregados — evita full scan em tempo real

### Tráfego (Ahoy)

- Gem `ahoy_matey` server-side; **IP não persistido** na visita
- País agregado quando disponível via CDN
- Página `/admin/traffic` — top paths e distribuição horária

### Export e alertas

- CSV de métricas agregadas + totais resumidos — sem tokens
- Alerta opcional `ADMIN_ALERT_EMAIL` se DAU cair abaixo de `ADMIN_DAU_DROP_THRESHOLD`

### Retenção

- Eventos raw: revisar trimestralmente (backlog ops); agregados diários mantidos para histórico de validação

## Consequências

### Positivas

- Visibilidade operacional imediata pós-deploy
- Monolith Rails alinhado ao [ADR 0005](0005-rails-monolith-architecture.md)
- Base para funil convite → RSVP → sorteio

### Negativas

- Mais tabelas e jobs para operar
- Ahoy exige menção na política de privacidade antes de produção
- DAU via eventos first-party complementa (não substitui) `last_seen_at`

## Critérios de aceite

- [x] Admin promovido via console acessa `/admin`
- [x] Não-admin recebe 403
- [x] Instrumentação dos fluxos MVP registrada
- [x] Agregador diário idempotente
- [x] Export CSV sem tokens
- [ ] Política de privacidade atualizada antes de tracking em prod (operacional)

## Referências

- [Plano 07](../plans/07-admin-analytics-dashboard/README.md)
- [ADR 0005 — Monolith](0005-rails-monolith-architecture.md)
