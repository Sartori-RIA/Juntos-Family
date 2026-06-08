# Padrões Ruby e Rails

Convenções de código Ruby/Rails para o Juntos Family. Complementa [language-conventions.md](language-conventions.md) (idioma) e [git-workflow.md](git-workflow.md) (entregas).

## Referências oficiais

| Fonte | Uso |
|-------|-----|
| [Ruby on Rails Guides](https://guides.rubyonrails.org/) | Arquitetura, MVC, routing, Active Record, testing, security |
| [RuboCop Rails Omakase](https://github.com/rails/rubocop-rails-omakase) | Estilo Ruby/Rails do projeto (via `.rubocop.yml`) |
| [Brakeman](https://brakemanscanner.org/docs/) | Análise estática de segurança Rails |
| [bundler-audit](https://github.com/rubysec/bundler-audit) | CVEs conhecidas em gems do Gemfile |

**Regra:** em dúvida entre inventar padrão e seguir Rails Guide, seguir o Guide.

---

## Rails Guide — práticas esperadas

### Estrutura e MVC

- Lógica de domínio em **models** e **services** (`app/services/`), não em controllers grossos
- Controllers finos: params → authorize → delegate → respond
- Views/ERB para apresentação; partials reutilizáveis; helpers só para formatação simples
- Mailers em `app/mailers/`; jobs em `app/jobs/` para trabalho assíncrono

### Convenções Rails

- Nomes de tabela plural, model singular (`events`, `Event`)
- RESTful routes quando fizer sentido (`resources :events`)
- **Strong Parameters** em controllers — nunca `params` cru em mass assignment
- Scopes e métodos de query nomeados no model; evitar SQL raw sem bind
- Validations no model; custom validators em `app/validators/` se crescer
- I18n para strings de UI e erros ao usuário — [i18n-structure.md](i18n-structure.md)

### Active Record

- Preferir `find_by` + guard clause a exceções para fluxo esperado
- `includes` / `preload` para evitar N+1 em listagens
- Migrations reversíveis quando possível; uma preocupação por migration
- Índices em FKs e colunas de busca frequente

### Testing (RSpec)

- Framework: **RSpec** (`rspec-rails`) — não Minitest
- Specs em `spec/` (`models`, `requests`, `services`)
- Fixtures em `spec/fixtures/`
- Comando: `bundle exec rspec`
- Request specs para fluxos HTTP; model specs para domínio

### Autenticação

- **Argon2** via concern `AuthenticatableWithArgon2` — não `has_secure_password` / bcrypt

### I18n

- Arquivos em `config/locales/<domínio>/<locale>.yml` — ver [i18n-structure.md](i18n-structure.md)

### Uploads

- **Active Storage** para arquivos (capas, anexos)

### Autorização (futuro)

- **CanCanCan** planejado pós-MVP — ver [stack-preferences.md](stack-preferences.md)

### Segurança (Guides + projeto)

- [Securing Rails Applications](https://guides.rubyonrails.org/security.html)
- CSRF habilitado; cookies seguros em produção
- Sanitizar output; escapar HTML em views
- URLs user-generated: [wishlist-url-security.md](wishlist-url-security.md)

---

## RuboCop

### Configuração

O projeto herda **rubocop-rails-omakase** em [`.rubocop.yml`](../../.rubocop.yml). Não divergir sem motivo documentado.

### Workflow

```bash
bin/rubocop              # lint completo
bin/rubocop -a             # autocorrect seguro
bin/rubocop -A             # autocorrect agressivo — revisar diff
```

### Regras

- **CI deve passar** — job `lint` roda `bin/rubocop -f github`
- Corrigir offenses antes de abrir PR; não commitar com lint quebrado
- Desabilitar cop (`rubocop:disable`) só localmente e com comentário breve **why**
- Overrides globais em `.rubocop.yml`; deuda temporária em `.rubocop_todo.yml` se necessário — preferir corrigir código
- Não reformataar arquivos inteiros fora do escopo do PR

---

## bundler-audit

Audita gems do `Gemlock` contra CVEs públicas.

### Workflow

```bash
bin/bundler-audit          # audit padrão
bundle audit check --update   # atualizar DB de advisories antes de investigar
```

### Configuração

Ignorar CVEs em [`config/bundler-audit.yml`](../../config/bundler-audit.yml) **somente** quando:

1. CVE confirmada como não aplicável ao uso do projeto
2. Entrada documentada com comentário (CVE id + razão)
3. Plano de remediação se for mitigação temporária

**Proibido:** ignorar CVEs em massa para “verde na CI” sem análise.

### Quando falhar

1. Identificar gem afetada e versão corrigida
2. Atualizar gem (`bundle update <gem>`) no mesmo PR quando possível
3. Se update quebra compatibilidade, PR dedicado com nota de segurança
4. Só então adicionar ignore temporário com prazo/revisão

---

## Brakeman

Análise estática de vulnerabilidades Rails (SQL injection, XSS, mass assignment, etc.).

### Workflow

```bash
bin/brakeman --no-pager
bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error   # igual CI local (bin/ci)
```

### Regras

- **Warnings novos = bloquear merge** até corrigir ou falso positivo documentado
- Corrigir a causa raiz (ex.: `html_safe` desnecessário, SQL interpolado)
- Falso positivo raro: `config/brakeman.ignore` com JSON justificado — revisar em PR
- Rodar Brakeman após mudanças em controllers, models, SQL, renderização de HTML, redirects

### Alertas comuns neste projeto

| Área | Cuidado |
|------|---------|
| Wishlist URLs | Sem `redirect_to params[:url]`; sem open redirect |
| Strong params | Permit list explícita em `WishlistItem`, `Event`, etc. |
| Views | Escapar conteúdo user; `link_to` só com URLs validadas |
| SQL | Sempre bind params; sem string interpolation em `where` |

---

## CI local — `bin/ci`

Antes de PR, rodar a pipeline local:

```bash
bin/ci
```

Ordem em [`config/ci.rb`](../../config/ci.rb):

1. Setup
2. RuboCop
3. bundler-audit
4. importmap audit
5. Brakeman (`--exit-on-warn --exit-on-error`)
6. Tests + seeds

GitHub Actions ([`.github/workflows/ci.yml`](../../.github/workflows/ci.yml)) espelha lint e security scans.

### Checklist pré-PR

- [ ] `bin/rubocop` limpo
- [ ] `bin/bundler-audit` limpo (ou ignore justificado)
- [ ] `bin/brakeman` sem warnings novos
- [ ] `bin/rails test` verde
- [ ] Escopo alinhado a fase completa do plano ([git-workflow.md](git-workflow.md))

---

## Exemplos alinhados ao projeto

### Service (inglês, responsabilidade única)

```ruby
# app/services/wishlist/url_safety_validator.rb
module Wishlist
  class UrlSafetyValidator
    def initialize(url)
      @url = url
    end

    def valid?
      # ...
    end

    def error_key
      # I18n key for UI
    end
  end
end
```

### Controller (strong params, delegação)

```ruby
def create
  @item = @wishlist.items.build(item_params)
  if @item.save
    redirect_to @wishlist, notice: t(".created")
  else
    render :new, status: :unprocessable_entity
  end
end

private

def item_params
  params.require(:wishlist_item).permit(:url, :price_min, :price_max, :notes)
end
```

---

## Referências internas

- [Convenções de idioma](language-conventions.md)
- [Git workflow](git-workflow.md)
- [Segurança URLs wishlist](wishlist-url-security.md)
- [AGENTS.md](../../AGENTS.md)
