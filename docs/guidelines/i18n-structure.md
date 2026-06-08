# Estrutura de I18n

Organização de traduções do Juntos Family.

## Princípio

Arquivos separados por **domínio** e **locale**, não um monolito por idioma.

## Layout

```
config/locales/
├── app/                      # global: nome do app, tagline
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
└── errors/                   # form_header, mensagens compartilhadas
```

## Formato de arquivo

Cada arquivo começa com a chave do locale:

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

## Locales suportados

| Locale | Papel |
|--------|--------|
| `pt-BR` | **Default** — copy primário |
| `en` | Secundário |
| `es` | Secundário |

Configurado em `config/application.rb` (`default_locale`, `available_locales`).

Traduções padrão Rails e Devise vêm das gems **`rails-i18n`** e **`devise-i18n`**. O projeto mantém YAML próprio só para copy específico do Juntos (views, mailers de domínio, etc.).

## Onde colocar novas strings

| Tipo | Pasta |
|------|--------|
| Model / atributo AR | `config/locales/models/<model>/` |
| View / controller flash | `config/locales/views/<feature>/` |
| Mailer | `config/locales/mailers/<mailer>/` |
| App-wide | `config/locales/app/` |
| Erros genéricos | `config/locales/errors/` |

Ao adicionar feature nova, criar **os três locales** (pt-BR, en, es) no mínimo com pt-BR completo.

## Código

- Chaves I18n em **inglês** (`sessions.sign_in`)
- Valores traduzidos nos YAML
- Views: `t(".title")` ou `t("sessions.new.title")`

## Referências

- [stack-preferences.md](stack-preferences.md)
- [language-conventions.md](language-conventions.md)
