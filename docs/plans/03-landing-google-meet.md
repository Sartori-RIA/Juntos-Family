# Plano 03 — Landing page, Google Sign-In e Google Meet

**Nº:** 03  
**Arquivo:** `03-landing-google-meet.md`  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](./01-mvp-product.md)  
**Branch:** `feature/landing-google-meet` _(merge pendente)_  
**Continua em:** [04 — Vinculação Google](./04-google-account-linking/README.md) · [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md)

Expansão de aquisição (marketing público), login social e suporte a eventos remotos com videoconferência.

> **Relacionado:** [juntos-project-overview.md](../context/juntos-project-overview.md), [ux-principles.md](../guidelines/ux-principles.md), [ADR 0009](../adr/0009-devise-argon2-authentication.md), [ADR 0011](../adr/0011-google-oauth-sign-in.md)  
> **ADRs:** [0011](../adr/0011-google-oauth-sign-in.md) (OAuth) — Calendar/Meet automático exige ADR futuro (Fase 3b)

---

## Objetivo

| Iniciativa | Por quê |
|------------|---------|
| **Landing page** | Explicar valor, converter visitantes em cadastros, SEO e compartilhamento orgânico |
| **Login com Google** | Reduzir fricção no onboarding (público familiar + times remotos) |
| **Google Meet** | Famílias e grupos à distância realizam o evento no mesmo “lugar” virtual |

Alinhado ao posicionamento: *“Together, even when apart.”* e ao público secundário (famílias internacionais, times remotos).

---

## Estado atual (entregue)

| Área | Implementação |
|------|---------------|
| Página inicial | `LandingController` — landing marketing; logado → `events_path` |
| Autenticação | Devise + Argon2 + **Google OAuth** (`user_identities`) |
| Evento remoto | `remote` + `meeting_url` manual (Meet, Zoom, Teams) |
| i18n | Landing, Devise, eventos — pt-BR, en, es |

---

## Estado anterior (MVP — superado)

| Área | Antes | Gap (resolvido) |
|------|-------|-----------------|
| Página inicial | `HomeController#show` — hero simples | Landing completa com SEO |
| Autenticação | Só email/senha | Google Sign-In + vinculação |
| Evento remoto | Só data + descrição | Link de videoconferência |

---

## Visão geral das fases

```
Fase 1 ─ Landing page pública (marketing + conversão)
Fase 2 ─ Google Sign-In (Devise + OmniAuth)
Fase 3a ─ Meet: campo manual + exibição no evento/convite
Fase 3b ─ Meet: criação via Calendar API **somente se organizador ligar toggle** (opt-in)
```

Ordem sugerida: **1 → 2 → 3a → 3b**. Meet manual entrega valor rápido; API exige escopos extras e consentimento.

---

## Fase 1 — Landing page

**Status da fase:** completo

### Objetivo

Página pública que **vende** o Juntos antes do login — diferente do dashboard do organizador.

### Roteamento proposto

| Rota | Comportamento |
|------|---------------|
| `GET /` | Visitante → landing marketing; logado → redirect `events_path` |
| `GET /events` | Dashboard autenticado (inalterado) |

Alternativa futura: subdomínio `www` vs. `app` — **fora do escopo inicial** (monolith, [ADR 0005](../adr/0005-rails-monolith-architecture.md)).

### Seções da página (mobile-first)

1. **Hero** — headline emocional, subcopy, CTA primário “Criar evento grátis”, secundário “Como funciona”
2. **Problema → solução** — WhatsApp caótico vs. convites, RSVP, wishlist, sorteio em um lugar
3. **Como funciona** — 3–4 passos ilustrados (criar → convidar → wishlist → sortear)
4. **Para quem** — famílias à distância, amigos, Natal, aniversários, times remotos
5. **Destaques** — mobile-first, gratuito na validação, convites por link, wishlist com qualquer loja
6. **Social proof** (quando houver) — depoimentos, contador de eventos (opcional, dados agregados)
7. **FAQ** — gratuito?, privacidade do sorteio, convidado precisa de conta?, idiomas
8. **Footer** — login, [termos](/terms), [privacidade](/privacy), locale switcher

### UX / visual

- Seguir [ux-principles.md](../guidelines/ux-principles.md): acolhedor, calmo, moderno — **não** landing “SaaS corporativo”
- Paleta atual (amber + stone); hero com gradiente sutil (consistente com página 404)
- Imagens: fotos reais ou ilustrações leves — evitar clip-art de “amigo secreto genérico”
- **Uma** ação primária por viewport no hero

### SEO & compartilhamento

- `content_for :title`, `meta_description`, Open Graph (`og:title`, `og:description`, `og:image`)
- Imagem OG dedicada (1200×630) — evento/família, logo Juntos
- `hreflang` para pt-BR, en, es
- Heading hierarchy (`h1` único no hero)
- Performance: lazy load imagens; evitar JS pesado na landing

### i18n

Arquivos: `config/locales/views/landing/{pt-BR,en,es}.yml`

Copy de referência (pt-BR):

- Headline: *“Celebrar juntos, mesmo longe.”*
- Sub: *“Convites, listas de desejos e amigo secreto — simples, bonito e no celular.”*

### Implementação técnica

```
app/controllers/landing_controller.rb
app/views/landing/show.html.erb
app/views/layouts/landing.html.erb
app/helpers/landing_helper.rb
```

- [x] Layout `landing` sem nav de app logado; header com logo + Entrar + cadastro
- [x] Seções hero, problema/solução, como funciona, público, destaques, FAQ, CTA
- [x] Redirect `/` → `events_path` se logado
- [x] SEO: title, meta description, Open Graph, hreflang (pt-BR, en, es)
- [x] i18n dedicado em `config/locales/views/landing/`
- [x] Seletor de idioma no footer (session via `?locale=`)
- [x] Imagem OG dedicada (`public/og-image.png`, 1024×537 — compartilhamento social)
- [x] Specs: request (200, CTAs, redirect logado, locale); helper

### Métricas

- Clique CTA → cadastro (UTM opcional: `?utm_source=landing`)
- Taxa bounce / scroll (Fase posterior — [07-admin-analytics-dashboard.md](07-admin-analytics-dashboard/README.md))

---

## Fase 2 — Autenticação com Google

**Status da fase:** completo

### Objetivo

“Continuar com Google” no cadastro e login, **mantendo** email/senha para quem preferir.

### Stack proposta

| Peça | Escolha |
|------|---------|
| Gem | `omniauth-google-oauth2` |
| Devise | módulo `:omniauthable` em `User` |
| Contas | Tabela `user_identities` (provider, uid, email) **ou** colunas `provider`/`uid` no User |

Recomendação: **`user_identities`** — suporta múltiplos providers no futuro (Apple, Microsoft).

```ruby
# user_identities
#   user_id:references
#   provider:string   # "google_oauth2"
#   uid:string
#   email:string
#   index unique [provider, uid]
```

### Fluxos

| Cenário | Comportamento |
|---------|---------------|
| Novo email Google | Cria `User` (nome do profile) + `UserIdentity`; login |
| Email já existe (cadastro email/senha) | Tela “Vincular conta Google?” — exige senha atual **ou** magic link one-time |
| Login Google, identity já vinculada | Login direto |
| Conta só Google, sem senha | Permitir; oferecer “definir senha” opcional em configurações |

### UI

- [x] Botão “Continuar com Google” em `devise/sessions/new` e `devise/registrations/new`
- [x] Botão na landing (hero, CTA, header) e header do app
- [x] Estilo Google (logo SVG + texto); touch ≥ 44px
- [x] Tela de vinculação (`GoogleAccountLinksController`) com senha
- [x] Conta só Google: definir senha em `/users/edit` (Minha conta)

### Configuração

```yaml
# ENV (nunca commitar)
GOOGLE_OAUTH_CLIENT_ID=
GOOGLE_OAUTH_CLIENT_SECRET=
```

Google Cloud Console:

- OAuth consent screen (app name, logo, privacy policy URL quando houver)
- **Redirect URIs:** `http://localhost:3000/users/auth/google_oauth2/callback` (dev) + `https://APP_HOST/users/auth/google_oauth2/callback` (prod)
- **JavaScript origins:** `http://localhost:3000` + `https://APP_HOST`
- Escopos Fase 2: **`openid`, `email`, `profile`** apenas — **sem** Calendar

### Segurança

- `OmniAuth.config.allowed_request_methods = [:post]` (CSRF)
- Validar `email_verified` do Google antes de confiar no email
- Não usar email Google como único fator para vincular conta sensível sem confirmação
- Log de novos vínculos OAuth (opcional)

### LGPD / privacidade

- Política de privacidade mencionando Google OAuth e dados recebidos (nome, email, avatar URL)
- Não persistir tokens Google além do necessário; refresh token só se Fase 3b exigir Calendar

### Testes

- [x] OmniAuth test mode (`OmniAuth.config.test_mode`)
- [x] Request spec: callback cria user; callback vincula user existente; email não verificado → erro amigável
- [x] Service spec: `Users::GoogleOauthCallback`
- [x] Request spec: fluxo de vinculação com senha (`GoogleAccountLinksController`)

---

## Fase 3 — Google Meet (eventos remotos)

### Objetivo

Organizador marca evento como remoto e participantes acessam a videoconferência a partir do evento e do convite.

### Fase 3a — Link manual (MVP+ rápido)

**Status da fase:** completo

**Sem** Calendar API — baixo risco, ship rápido.

```ruby
# events
#   remote:boolean, default: false, null: false
#   meeting_url:string, null: true
```

- [x] `Events::MeetingUrlValidator` (Meet, Zoom, Teams)
- [x] Formulário de evento + badge/exibição em `events/show` e `invites/show`
- [x] Botão “Entrar na videoconferência”
- [x] E-mails de convite e pós-sorteio
- [x] Specs do validador

| Regra | Detalhe |
|-------|---------|
| `remote` true | Exibe campo meeting; recomendado validar host `meet.google.com` (e opcionalmente `zoom.us`, `teams.microsoft.com`) |
| UI evento | Checkbox “Evento remoto” + input URL ou botão “Colar link do Meet” |
| Exibição | `events/show`, `invites/show`, emails de convite e pós-sorteio |
| Convidado | Botão “Entrar na videoconferência” (`target="_blank"`, `rel="noopener noreferrer"`) |

Copy (pt-BR): *“Encontro online”* / *“Entrar no Google Meet”*

Validador: `Events::MeetingUrlValidator` — HTTPS, host allowlist, sem javascript/data URLs (mesmo espírito da [wishlist-url-security.md](../guidelines/wishlist-url-security.md)).

### Planos seguintes (fora deste escopo)

| Fase | Plano | Resumo |
|------|-------|--------|
| **2b** | [04 — Vinculação Google](./04-google-account-linking/README.md) | Vincular/desvincular em Minha conta; reforço do fluxo no login |
| **3b** | [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md) | Meet via Calendar **com toggle opt-in**; ADR 0012; fallback manual (3a) |

Fluxo reativo de vinculação no login (senha na tela de link) **já entregue** neste plano (Fase 2a).

### Emails & convites

Incluir bloco Meet quando `meeting_url` presente:

- `ParticipantMailer#invitation`
- `ParticipantMailer#draw_notification`
- Lembretes futuros ([06-post-draw-rsvp-wishlist-notifications.md](06-post-draw-rsvp-wishlist-notifications/README.md))

---

## Interações entre iniciativas

```mermaid
flowchart LR
  LP[Landing page] -->|CTA| REG[Cadastro]
  REG --> EMAIL[Email/senha]
  REG --> GOOGLE[Google OAuth]
  GOOGLE --> APP[Criar evento]
  EMAIL --> APP
  APP --> REMOTE{Remoto?}
  REMOTE -->|Sim 3a| PASTE[Colar link Meet]
  REMOTE -->|Sim + toggle 3b| API[Calendar API cria Meet]
  PASTE --> INV[Convite / RSVP]
  API --> INV
```

---

## Ordem de entrega

| Fase | Entrega | Esforço | ADR |
|------|---------|---------|-----|
| **1** | Landing layout + seções + SEO + i18n + redirect logado | M | Opcional |
| **2a** | `user_identities` + OmniAuth Google + botões Devise | M | Sim |
| **2b** | Vinculação proativa + desvincular — [plano](04-google-account-linking/README.md) | M | — |
| **3a** | `remote` + `meeting_url` + UI + convites + validator | P–M | Não |
| **3b** | Calendar API + criar Meet — [plano](05-google-meet-calendar-api/README.md) | G | ADR 0012 |
| **3c** | Sync evento ↔ Calendar (opcional) | M | — |

**P** = pequeno · **M** = médio · **G** = grande

---

## Fora de escopo (explicitamente)

- Zoom / Teams nativos (só link colado em 3a se allowlist expandir)
- Google Meet **sem** conta Google do organizador (3a sempre disponível)
- Landing com blog/CMS — conteúdo estático i18n basta na v1
- Login Apple/Facebook — backlog separado
- Gravação ou transcrição de reuniões

---

## Testes obrigatórios

- Landing: anônimo vê hero + FAQ; usuário logado em `/` → `events_path`
- Google OAuth: novo user, user existente, email não verificado
- Meet 3a: URL inválida rejeitada; convite exibe botão Meet
- Token de convite **não** expõe dados de outros participantes ao abrir Meet
- Meet 3b: ver testes em [05 — Meet Calendar API](./05-google-meet-calendar-api/README.md)

---

## Referências

- [Visão de produto](../context/juntos-project-overview.md) — audiência remota/internacional
- [Devise + Argon2](../adr/0009-devise-argon2-authentication.md)
- [Princípios UX](../guidelines/ux-principles.md)
- [Google Calendar API — conference data](https://developers.google.com/calendar/api/guides/create-events#conferencing)
- [Google OAuth brand guidelines](https://developers.google.com/identity/branding-guidelines)
