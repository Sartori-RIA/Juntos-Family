# ADR 0011 — Login com Google (OAuth 2.0)

## Status

Aceito

## Contexto

O onboarding por e-mail/senha ([ADR 0009](0009-devise-argon2-authentication.md)) funciona, mas adiciona fricção para famílias e grupos que já usam Google. A [landing page](../plans/03-landing-google-meet.md) precisa de conversão rápida; login social reduz abandono no cadastro.

Requisitos:

- Manter e-mail/senha para quem preferir
- Suportar múltiplos providers no futuro (Apple, Microsoft)
- Não armazenar tokens Google além do necessário na Fase 2
- Vincular conta Google a usuário existente só com confirmação (senha)

## Decisão

1. **Gem:** `omniauth-google-oauth2` + `omniauth-rails_csrf_protection`
2. **Devise:** `:omniauthable` com provider `google_oauth2`
3. **Identidades:** tabela `user_identities` (`provider`, `uid`, `email`) — uma por provider por usuário
4. **Escopos:** `email`, `profile` apenas — **sem** Calendar na Fase 2
5. **Fluxos:**
   - Novo e-mail Google verificado → cria `User` + `UserIdentity`
   - E-mail já cadastrado → tela de vinculação com senha atual
   - Conta só Google → `encrypted_password` opcional; pode definir senha depois em `/users/edit`
6. **Segurança:** `OmniAuth.config.allowed_request_methods = [:post]`; rejeitar `email_verified: false`
7. **Meet automático (Calendar API):** fora deste ADR — [plano 05](../plans/05-google-meet-calendar-api/README.md)

## Consequências

### Positivas

- Onboarding mais rápido; botões na landing, header e Devise
- `user_identities` extensível para outros providers
- Sem refresh token nem escopo Calendar — superfície de ataque menor

### Negativas

- Dependência de credenciais Google Cloud (`GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`)
- Redirect URIs por ambiente (localhost + produção)
- Política de privacidade deve mencionar dados recebidos do Google (quando publicada)

## Alternativas consideradas

| Alternativa | Motivo de rejeição |
|-------------|-------------------|
| Colunas `provider`/`uid` no `User` | Não escala para múltiplos providers |
| Magic link para vincular conta | Mais complexo; senha atual basta no MVP |
| Calendar + Meet na mesma entrega | Escopos extras, ADR e tokens — Fase 3b separada |

## Branding (OAuth consent screen)

Logo do app para upload no Google Cloud Console: `public/google-oauth-logo.png` (120×120 px PNG transparente, ~9 KB, &lt; 1 MB). Favicon/UI usam `public/icon.svg` (sem fundo) com fallback `public/icon.png`.

## Referências

- [Plano Landing + Google + Meet](../plans/03-landing-google-meet.md)
- [Google OAuth brand guidelines](https://developers.google.com/identity/branding-guidelines)
- [ADR 0009 — Devise + Argon2](0009-devise-argon2-authentication.md)
