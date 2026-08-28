# Ruby and Rails standards

Ruby/Rails code conventions for Juntos Family. Complements [language-conventions.md](language-conventions.md) (language) and [git-workflow.md](git-workflow.md) (deliveries).

## Official references

| Source | Use |
|--------|-----|
| [Ruby on Rails Guides](https://guides.rubyonrails.org/) | Architecture, MVC, routing, Active Record, testing, security |
| [RuboCop Rails Omakase](https://github.com/rails/rubocop-rails-omakase) | Project Ruby/Rails style (via `.rubocop.yml`) |
| [Brakeman](https://brakemanscanner.org/docs/) | Static analysis of Rails security |
| [bundler-audit](https://github.com/rubysec/bundler-audit) | Known CVEs in Gemfile gems |

**Rule:** when in doubt between inventing a pattern and following the Rails Guide, follow the Guide.

---

## Rails Guide — expected practices

### Structure and MVC

- Domain logic in **models** and **services** (`app/services/`), not in fat controllers
- Thin controllers: params → authorize → delegate → respond
- Views/ERB for presentation; reusable partials; helpers only for simple formatting
- Mailers in `app/mailers/`; jobs in `app/jobs/` for async work

### Rails conventions

- Plural table names, singular model (`events`, `Event`)
- RESTful routes when they make sense (`resources :events`)
- **Strong Parameters** in controllers — never raw `params` in mass assignment
- Named scopes and query methods on the model; avoid raw SQL without binds
- Validations on the model; custom validators in `app/validators/` if they grow
- I18n for UI strings and user-facing errors — [i18n-structure.md](i18n-structure.md)

### Active Record

- Prefer `find_by` + guard clause over exceptions for expected flow
- `includes` / `preload` to avoid N+1 in listings
- Reversible migrations when possible; one concern per migration
- Indexes on FKs and frequently searched columns

### Testing (RSpec)

- Framework: **RSpec** (`rspec-rails`) — not Minitest
- Specs in `spec/` (`models`, `requests`, `services`)
- Fixtures in `spec/fixtures/`
- Command: `bundle exec rspec`
- Request specs for HTTP flows; model specs for domain

### Authentication

- **Argon2** via the `AuthenticatableWithArgon2` concern — not `has_secure_password` / bcrypt

### I18n

- Files in `config/locales/<domain>/<locale>.yml` — see [i18n-structure.md](i18n-structure.md)

### Uploads

- **Active Storage** for files (covers, attachments)

### Authorization (future)

- **CanCanCan** planned post-MVP — see [stack-preferences.md](stack-preferences.md)

### Security (Guides + project)

- [Securing Rails Applications](https://guides.rubyonrails.org/security.html)
- CSRF enabled; secure cookies in production
- Sanitize output; escape HTML in views
- User-generated URLs: [wishlist-url-security.md](wishlist-url-security.md)

---

## RuboCop

### Configuration

The project inherits **rubocop-rails-omakase** in [`.rubocop.yml`](../../.rubocop.yml). Do not diverge without a documented reason.

### Workflow

```bash
bin/rubocop              # full lint
bin/rubocop -a             # safe autocorrect
bin/rubocop -A             # aggressive autocorrect — review the diff
```

### Rules

- **CI must pass** — the `lint` job runs `bin/rubocop -f github`
- Fix offenses before opening a PR; do not commit with broken lint
- Disable a cop (`rubocop:disable`) only locally and with a brief **why** comment
- Global overrides in `.rubocop.yml`; temporary debt in `.rubocop_todo.yml` if needed — prefer fixing the code
- Do not reformat entire files outside the PR scope

---

## bundler-audit

Audits gems in the `Gemfile.lock` against public CVEs.

### Workflow

```bash
bin/bundler-audit          # default audit
bundle audit check --update   # update the advisories DB before investigating
```

### Configuration

Ignore CVEs in [`config/bundler-audit.yml`](../../config/bundler-audit.yml) **only** when:

1. The CVE is confirmed as not applicable to how the project uses the gem
2. The entry is documented with a comment (CVE id + reason)
3. There is a remediation plan if it is a temporary mitigation

**Forbidden:** ignoring CVEs in bulk to “go green in CI” without analysis.

### When it fails

1. Identify the affected gem and the fixed version
2. Update the gem (`bundle update <gem>`) in the same PR when possible
3. If the update breaks compatibility, a dedicated PR with a security note
4. Only then add a temporary ignore with a review deadline

---

## Brakeman

Static analysis of Rails vulnerabilities (SQL injection, XSS, mass assignment, etc.).

### Workflow

```bash
bin/brakeman --no-pager
bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error   # same as local CI (bin/ci)
```

### Rules

- **New warnings = block merge** until fixed or a documented false positive
- Fix the root cause (e.g. unnecessary `html_safe`, interpolated SQL)
- Rare false positive: `config/brakeman.ignore` with justified JSON — review in the PR
- Run Brakeman after changes to controllers, models, SQL, HTML rendering, redirects

### Common alerts in this project

| Area | Watch out |
|------|-----------|
| Wishlist URLs | No `redirect_to params[:url]`; no open redirect |
| Strong params | Explicit permit list on `WishlistItem`, `Event`, etc. |
| Views | Escape user content; `link_to` only with validated URLs |
| SQL | Always bind params; no string interpolation in `where` |

---

## Local CI — `bin/ci`

Before a PR, run the local pipeline:

```bash
bin/ci
```

Order in [`config/ci.rb`](../../config/ci.rb):

1. Setup
2. RuboCop
3. bundler-audit
4. importmap audit
5. Brakeman (`--exit-on-warn --exit-on-error`)
6. Tests + seeds

GitHub Actions ([`.github/workflows/ci.yml`](../../.github/workflows/ci.yml)) mirrors lint and security scans.

### Pre-PR checklist

- [ ] `bin/rubocop` clean
- [ ] `bin/bundler-audit` clean (or a justified ignore)
- [ ] `bin/brakeman` with no new warnings
- [ ] `bin/rails test` green
- [ ] Scope aligned to a complete plan phase ([git-workflow.md](git-workflow.md))

---

## Examples aligned with the project

### Service (English, single responsibility)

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

### Controller (strong params, delegation)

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

## Internal references

- [Language conventions](language-conventions.md)
- [Git workflow](git-workflow.md)
- [Wishlist URL security](wishlist-url-security.md)
- [AGENTS.md](../../AGENTS.md)
