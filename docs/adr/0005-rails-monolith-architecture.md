# ADR 0005 — Arquitetura Rails monolith

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Produto / Engenharia

## Contexto

O Juntos precisa validar demanda rapidamente com custo operacional mínimo (~$10–40/mês). A equipe é pequena; velocidade de iteração e simplicidade de deploy são prioritárias sobre escalabilidade prematura.

Ver: [context/juntos-project-overview.md](../context/juntos-project-overview.md)

## Decisão

Adotar **Rails 8 monolith** como única aplicação — sem separação API/frontend, sem microservices, sem sistemas distribuídos no MVP.

### Stack confirmada

| Camada | Tecnologia |
|--------|------------|
| Backend + UI | Rails 8, ERB, Hotwire (Turbo + Stimulus) |
| Estilo | TailwindCSS |
| Banco | PostgreSQL |
| Jobs | Active Job + Solid Queue (DB-backed) |
| Deploy | Kamal (primário; alternativas: Hatchbox, Fly.io, Railway, Hetzner) |
| Email | Resend, Postmark ou Amazon SES (escolher na implementação) |
| Storage | Object storage simples para imagens de capa |

### Explicitamente evitar (MVP)

- Microservices
- Frontend separado (React/Vue SPA)
- Realtime desnecessário (Action Cable só se feature exigir)
- Sidekiq + Redis (avaliar migração só se Solid Queue limitar)
- Premature scaling patterns

## Consequências

### Positivas

- Desenvolvimento e deploy mais rápidos
- Manutenção e debugging centralizados
- Custo infra baixo (app única + Postgres + queue no DB)
- Convenções Rails aceleram CRUD de eventos/participantes

### Negativas

- Escala horizontal mais tardia se tráfego explodir
- Acoplamento UI/lógica (aceitável para MVP)

## Referências

- [Plano — MVP Produto](../plans/01-mvp-product.md)
- [ADR 0006 — Escopo MVP produto](0006-mvp-product-scope.md)
