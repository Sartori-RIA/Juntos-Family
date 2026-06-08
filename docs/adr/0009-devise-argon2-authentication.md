# ADR 0009 — Devise com Argon2 (devise-argon2)

**Status:** Aceito  
**Data:** 2026-06-08  
**Autores:** Engenharia

## Contexto

Autenticação inicial era manual (sessão + concern `AuthenticatableWithArgon2`). O time já utiliza **Devise + devise-argon2** no Ubuteco e precisará de reset de senha, remember me e extensões futuras (confirmável, OmniAuth).

**Doorkeeper** foi descartado — é OAuth2 provider para APIs, não substituto de login web.

## Decisão

Adotar **Devise 5** com **devise-argon2** para autenticação:

| Módulo Devise | Uso |
|---------------|-----|
| `:database_authenticatable` | Login email/senha |
| `:registerable` | Cadastro |
| `:recoverable` | Reset de senha |
| `:rememberable` | Lembrar sessão |
| `:validatable` | Validações de email/senha |
| `:argon2` | Hash Argon2id via `devise-argon2` |

- Coluna `encrypted_password` (migrada de `password_digest`)
- Pepper opcional: `ENV["ARGON2_SECRET_KEY"]` → `argon2_options[:secret]`
- Rotas: `devise_for :users`
- Views customizadas em `app/views/devise/` (Tailwind, mobile-first)
- I18n: `config/locales/views/devise/{pt-BR,en,es}.yml`

## Consequências

### Positivas

- Alinhado ao padrão Ubuteco / time
- Reset de senha e remember me sem código custom
- Base para confirmável, lockable, OmniAuth
- Menos código próprio para manter

### Negativas

- Dependência Devise (opinions, upgrade path)
- Views Devise precisam manutenção visual
- CanCanCan continua separado (futuro)

## Fora de escopo

- Doorkeeper / OAuth2
- `:confirmable` (ativar quando convites exigirem email confirmado)

## Referências

- [stack-preferences.md](../guidelines/stack-preferences.md)
- [devise-argon2](https://github.com/erdostom/devise-argon2)
