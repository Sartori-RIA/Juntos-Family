# ADR 0005 — Rails monolith architecture

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Product / Engineering

## Context

Juntos needs to validate demand quickly with minimum operational cost (~$10–40/month). The team is small; iteration speed and deploy simplicity take priority over premature scalability.

See: [context/juntos-project-overview.md](../context/juntos-project-overview.md)

## Decision

Adopt a **Rails 8 monolith** as the only application — no API/frontend split, no microservices, no distributed systems in the MVP.

### Confirmed stack

| Layer | Technology |
|-------|------------|
| Backend + UI | Rails 8, ERB, Hotwire (Turbo + Stimulus) |
| Style | TailwindCSS |
| Database | PostgreSQL |
| Jobs | Active Job + Solid Queue (DB-backed) |
| Deploy | Kamal (primary; alternatives: Hatchbox, Fly.io, Railway, Hetzner) |
| Email | Resend, Postmark, or Amazon SES (choose at implementation) |
| Storage | Simple object storage for cover images |

### Explicitly avoid (MVP)

- Microservices
- Separate frontend (React/Vue SPA)
- Unnecessary realtime (Action Cable only if a feature requires it)
- Sidekiq + Redis (evaluate migration only if Solid Queue becomes a limit)
- Premature scaling patterns

## Consequences

### Positive

- Faster development and deploy
- Centralized maintenance and debugging
- Low infra cost (single app + Postgres + queue in the DB)
- Rails conventions speed up event/participant CRUD

### Negative

- Horizontal scale comes later if traffic explodes
- UI/logic coupling (acceptable for the MVP)

## References

- [Plan — Product MVP](../plans/01-mvp-product.md)
- [ADR 0006 — Product MVP scope](0006-mvp-product-scope.md)
