# I18n structure

How translations are organized in Juntos Family.

## Principle

Separate files by **domain** and **locale**, not a monolith per language.

## Layout

```
config/locales/
├── app/                      # global: app name, tagline
│   ├── pt-BR.yml
│   ├── en.yml
│   └── es.yml
├── models/
│   ├── user/
│   │   ├── pt-BR.yml         # activerecord.models / attributes
│   │   ├── en.yml
│   │   └── es.yml
│   ├── event/
│   └── participant/
├── views/
│   ├── home/
│   ├── sessions/
│   └── registrations/
├── mailers/
│   └── application/
└── errors/                   # form_header, shared messages
```

## File format

Each file starts with the locale key:

```yaml
# config/locales/models/user/pt-BR.yml
pt-BR:
  activerecord:
    models:
      user: Usuário
    attributes:
      user:
        name: Nome
```

```yaml
# config/locales/views/sessions/pt-BR.yml
pt-BR:
  sessions:
    sign_in: Entrar
```

## Supported locales

| Locale | Role |
|--------|------|
| `pt-BR` | **Default** — primary copy |
| `en` | Secondary |
| `es` | Secondary |

Configured in `config/application.rb` (`default_locale`, `available_locales`).

Default Rails and Devise translations come from the **`rails-i18n`** and **`devise-i18n`** gems. The project keeps its own YAML only for Juntos-specific copy (views, domain mailers, etc.).

## Where to put new strings

| Type | Folder |
|------|--------|
| Model / AR attribute | `config/locales/models/<model>/` |
| View / controller flash | `config/locales/views/<feature>/` |
| Mailer | `config/locales/mailers/<mailer>/` |
| App-wide | `config/locales/app/` |
| Generic errors | `config/locales/errors/` |

When adding a new feature, create **all three locales** (pt-BR, en, es) with at least complete pt-BR.

## Code

- I18n keys in **English** (`sessions.sign_in`)
- Translated values in the YAML files
- Views: `t(".title")` or `t("sessions.new.title")`

## References

- [stack-preferences.md](stack-preferences.md)
- [language-conventions.md](language-conventions.md)
