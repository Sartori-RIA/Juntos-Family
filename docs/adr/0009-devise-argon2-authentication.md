# ADR 0009 — Devise with Argon2 (devise-argon2)

**Status:** accepted  
**Date:** 2026-06-08  
**Authors:** Engineering

## Context

Initial authentication was manual (session + `AuthenticatableWithArgon2` concern). The team already uses **Devise + devise-argon2** at Ubuteco and will need password reset, remember me, and future extensions (confirmable, OmniAuth).

**Doorkeeper** was discarded — it is an OAuth2 provider for APIs, not a substitute for web login.

## Decision

Adopt **Devise 5** with **devise-argon2** for authentication:

| Devise module | Use |
|---------------|-----|
| `:database_authenticatable` | Email/password login |
| `:registerable` | Sign-up |
| `:recoverable` | Password reset |
| `:rememberable` | Remember session |
| `:validatable` | Email/password validations |
| `:argon2` | Argon2id hash via `devise-argon2` |

- Column `encrypted_password` (migrated from `password_digest`)
- Optional pepper: `ENV["ARGON2_SECRET_KEY"]` → `argon2_options[:secret]`
- Routes: `devise_for :users`
- Custom views in `app/views/devise/` (Tailwind, mobile-first)
- I18n: `config/locales/views/devise/{pt-BR,en,es}.yml`

## Consequences

### Positive

- Aligned with the Ubuteco / team pattern
- Password reset and remember me without custom code
- Base for confirmable, lockable, OmniAuth
- Less custom code to maintain

### Negative

- Devise dependency (opinions, upgrade path)
- Devise views need visual maintenance
- CanCanCan remains separate (future)

## Out of scope

- Doorkeeper / OAuth2
- `:confirmable` (enable when invites require a confirmed email)

## References

- [stack-preferences.md](../guidelines/stack-preferences.md)
- [devise-argon2](https://github.com/erdostom/devise-argon2)
