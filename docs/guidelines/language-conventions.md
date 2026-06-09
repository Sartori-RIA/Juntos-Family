# Convenções de idioma

Regra do projeto: **documentação para IA em português; código em inglês.**

## Documentação (português)

Escrever em **português brasileiro**:

| Tipo | Exemplos |
|------|----------|
| ADRs | `docs/adr/*.md` |
| Guidelines | `docs/guidelines/*.md` |
| Planos | `docs/plans/NN-slug/` (épico) · `NN-slug/NNx-*.md` (sub) · `NN-slug.md` (plano único) — ver [plans/README.md](../plans/README.md) |
| Índices | `docs/README.md`, `docs/adr/README.md` |
| Instruções para agentes | `AGENTS.md` |

### Contexto do stakeholder

Arquivos em `docs/context/` podem permanecer no idioma original (ex.: inglês) quando forem transcrição literal de input externo. **Novos** documentos de contexto produzidos pela equipe ou por IA devem ser em português, com resumo em PT quando a fonte for outro idioma.

### Exceções

- Termos técnicos consagrados em inglês (ADR, MVP, commit, pull request) — ok manter
- Nomes de classes, métodos, gems e flags — sempre inglês, mesmo dentro de docs

## Código (inglês)

Todo código executável e identificadores em **inglês**:

| Elemento | Exemplo |
|----------|---------|
| Classes e módulos | `WishlistItem`, `UrlSafetyValidator` |
| Métodos e variáveis | `assign_participant`, `affiliate_url` |
| Arquivos e pastas | `app/services/wishlist/url_safety_validator.rb` |
| Migrations | `create_wishlist_items` |
| Rotas | `/events/:id/participants` |
| I18n keys | `wishlist.url_invalid` (valores traduzidos em `config/locales/`) |
| Comentários no código | inglês, breves, só quando necessário |
| Mensagens de commit | inglês, curtas — ver [git-workflow.md](git-workflow.md) |
| Testes | RSpec em `spec/` — descrições em inglês |
| Estilo Ruby | RuboCop Rails Omakase — ver [ruby-rails-standards.md](ruby-rails-standards.md) |

## Interface do usuário

Copy visível ao usuário final: **português** (locale primário `pt-BR`). Chaves i18n em inglês; strings em arquivos YAML.

## Checklist para agentes de IA

- [ ] ADR/guideline/plano novo → português
- [ ] Model, service, spec novo → nomes e comentários em inglês
- [ ] Mensagem ao usuário na UI → `pt-BR` via I18n
- [ ] Commit message → inglês, imperativo, curto
- [ ] `bundle exec rspec` / `bin/ci` limpos antes de PR

## Referências

- [Git workflow](git-workflow.md)
- [AGENTS.md](../../AGENTS.md)
