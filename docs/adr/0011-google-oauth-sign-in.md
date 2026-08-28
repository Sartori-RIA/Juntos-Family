# ADR 0011 — Google Sign-In (OAuth 2.0)

## Status

accepted

## Context

Email/password onboarding ([ADR 0009](0009-devise-argon2-authentication.md)) works, but adds friction for families and groups that already use Google. The [landing page](../plans/03-landing-google-meet.md) needs fast conversion; social login reduces sign-up drop-off.

Requirements:

- Keep email/password for those who prefer it
- Support multiple providers in the future (Apple, Microsoft)
- Do not store Google tokens beyond what Phase 2 needs
- Link a Google account to an existing user only with confirmation (password)

## Decision

1. **Gem:** `omniauth-google-oauth2` + `omniauth-rails_csrf_protection`
2. **Devise:** `:omniauthable` with provider `google_oauth2`
3. **Identities:** `user_identities` table (`provider`, `uid`, `email`) — one per provider per user
4. **Scopes:** `email`, `profile` only — **no** Calendar in Phase 2
5. **Flows:**
   - New verified Google email → creates `User` + `UserIdentity`
   - Email already registered → linking screen with current password
   - Google-only account → optional `encrypted_password`; can set a password later at `/users/edit`
6. **Security:** `OmniAuth.config.allowed_request_methods = [:post]`; reject `email_verified: false`
7. **Automatic Meet (Calendar API):** outside this ADR — [plan 05](../plans/05-google-meet-calendar-api/README.md)

## Consequences

### Positive

- Faster onboarding; buttons on landing, header, and Devise
- `user_identities` extensible to other providers
- No refresh token or Calendar scope — smaller attack surface

### Negative

- Dependence on Google Cloud credentials (`GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`)
- Redirect URIs per environment (localhost + production)
- Privacy policy must mention data received from Google (when published)

## Alternatives considered

| Alternative | Reason for rejection |
|-------------|----------------------|
| `provider`/`uid` columns on `User` | Does not scale to multiple providers |
| Magic link to link an account | More complex; current password is enough in the MVP |
| Calendar + Meet in the same delivery | Extra scopes, ADR, and tokens — separate Phase 3b |

## Branding (OAuth consent screen)

App logo for upload in Google Cloud Console: `public/google-oauth-logo.png` (120×120 px transparent PNG, ~9 KB, &lt; 1 MB). Favicon/UI uses `public/icon.svg` (no background) with fallback `public/icon.png`.

## References

- [Plan Landing + Google + Meet](../plans/03-landing-google-meet.md)
- [Google OAuth brand guidelines](https://developers.google.com/identity/branding-guidelines)
- [ADR 0009 — Devise + Argon2](0009-devise-argon2-authentication.md)
