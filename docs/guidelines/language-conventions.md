# Language conventions

Project rule: **documentation in English; executable code in English.** Product UI strings stay in I18n YAML (pt-BR, en, es).

## Documentation (English)

Write in **US English**:

| Type | Examples |
|------|----------|
| ADRs | `docs/adr/*.md` |
| Guidelines | `docs/guidelines/*.md` |
| Plans | `docs/plans/NN-slug/` (epic) · `NN-slug/NNx-*.md` (sub) · `NN-slug.md` (single plan) — see [plans/README.md](../plans/README.md) |
| Indexes | `docs/README.md`, `docs/adr/README.md` |
| Agent instructions | `AGENTS.md` |

### Stakeholder context

Files in `docs/context/` should be English. If you quote an external source in another language, add a short English summary.

### Exceptions

- Established English technical terms (ADR, MVP, commit, pull request) stay as-is
- Class, method, gem, and flag names are always English, including inside docs

## Code (English)

All executable code and identifiers in **English**:

| Element | Example |
|----------|---------|
| Classes and modules | `WishlistItem`, `UrlSafetyValidator` |
| Methods and variables | `assign_participant`, `affiliate_url` |
| Files and folders | `app/services/wishlist/url_safety_validator.rb` |
| Migrations | `create_wishlist_items` |
| Routes | `/events/:id/participants` |
| I18n keys | `wishlist.url_invalid` (translated values in `config/locales/`) |
| Code comments | English, brief, only when needed |
| Commit messages | English, short — see [git-workflow.md](git-workflow.md) |
| Tests | RSpec in `spec/` — descriptions in English |
| Ruby style | RuboCop Rails Omakase — see [ruby-rails-standards.md](ruby-rails-standards.md) |

## User interface

End-user copy: **pt-BR** (primary), plus **en** and **es**. I18n keys in English; strings in YAML files.

## Checklist for AI agents

- [ ] New ADR / guideline / plan → English
- [ ] New model, service, spec → English names and comments
- [ ] User-facing UI string → I18n (`pt-BR` / `en` / `es`)
- [ ] Commit message → English, imperative, short
- [ ] `bundle exec rspec` / `bin/ci` clean before a PR

## References

- [Git workflow](git-workflow.md)
- [AGENTS.md](../../AGENTS.md)
