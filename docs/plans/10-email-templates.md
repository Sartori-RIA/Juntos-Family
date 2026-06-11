# Plano 10 — Template de e-mail transacional

**Nº:** 10  
**Arquivo:** `10-email-templates.md`  
**Status:** completo (código entregue — smoke manual em staging/MailCatcher opcional)  
**Prioridade:** P2  
**Depende de:** [01 — MVP Produto](./01-mvp-product.md) (mailers existentes)  
**Branch:** `feature/email-templates`  
**Backlog:** [BL-054](./99-backlog.md)

---

## Objetivo

Substituir e-mails “cru” (HTML mínimo, texto solto) por um **layout de marca** consistente — logo, tipografia, botão de CTA, rodapé — em todos os e-mails transacionais (convites, sorteio, lembretes, Devise, admin).

Melhora percepção de produto e taxa de clique nos links de convite/sorteio.

---

## Estado atual

| Área | Hoje |
|------|------|
| Layout | `app/views/layouts/mailer.html.erb` — `<body>` vazio, sem estilo |
| `ParticipantMailer` | HTML básico (`<h1>`, `<p>`, link); versão `.text.erb` paralela |
| `AdminMailer` | HTML + texto simples |
| Devise mailers | Templates padrão em inglês em parte do copy |
| CSS | Comentário “inline needed”; **sem** `premailer` / partials compartilhados |
| Preview | Sem `ActionMailer::Preview` registrado |

Mailers ativos: `ParticipantMailer` (invitation, draw_notification, rsvp_reminder, event_reminder), `AdminMailer` (dau_drop_alert), Devise (reset password, etc.).

---

## Decisões de produto (fechar antes de codar)

| Decisão | Escolha |
|---------|---------|
| Formato | **Multipart** — sempre `text/html` + `text/plain` (acessibilidade + clientes sem HTML) |
| Estilo | Layout único Juntos — cores alinhadas ao app (stone/teal da UI), logo no topo |
| CSS | Estilos no layout + **`premailer-rails`** para inline automático (compatibilidade Gmail/Outlook) |
| CTA | Partial `_button.html.erb` — botão sólido, link de fallback no texto |
| Rodapé | Nome do app, link para site, “você recebeu porque…” contextual por mailer |
| i18n | Copy via `config/locales/mailers/` (pt-BR, en, es) — alinhar Devise com `devise-i18n` |
| Dark mode | Fora de escopo v1 — fundo claro fixo |
| Imagens | Logo como **URL absoluta** hospedada (asset pipeline / CDN); evitar anexos inline pesados |

---

## Fora de escopo

- Editor visual de templates no admin
- E-mails de marketing / newsletter
- Templates do plano [06a](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) (novos mailers entram já no layout)
- Personalização por organizador (cor do evento, etc.)

---

## Fase 1 — Fundação do layout

- [x] Adicionar gem `premailer-rails` (e lock no `Gemfile.lock`)
- [x] Refatorar `layouts/mailer.html.erb` — estrutura tabela-based (600px), header com logo, área de conteúdo, footer
- [x] Criar partials em `app/views/mailers/shared/`:
  - `_header.html.erb`
  - `_footer.html.erb`
  - `_button.html.erb` (label + url)
- [x] `layouts/mailer.text.erb` — yield + footer textual
- [x] Helper `MailerHelper` (se necessário): `mailer_logo_url`, `mailer_primary_color`

**Aceite:** mailer de smoke test renderiza HTML válido com CTA e logo; premailer inline aplicado.

---

## Fase 2 — ParticipantMailer

Migrar views existentes para usar partials; manter mesmas chaves i18n (`participant_mailer.*`).

- [x] `invitation` — html + text
- [x] `draw_notification` — html + text
- [x] `rsvp_reminder` — html + text
- [x] `event_reminder` — html + text
- [x] Revisar subjects e preview text (primeira linha do texto)

**Aceite:** os quatro e-mails exibem layout de marca; links de convite/sorteio como botão no HTML e URL no texto.

---

## Fase 3 — Devise mailers

- [x] Estilizar `app/views/devise/mailer/*` com o mesmo layout (via `config.parent_mailer = ApplicationMailer`)
- [x] Garantir copy em pt-BR/en/es via locales existentes (`devise-i18n`)
- [x] Reset password e email changed com CTA destacado

**Aceite:** fluxo “esqueci minha senha” envia e-mail com template Juntos.

---

## Fase 4 — AdminMailer

- [x] `dau_drop_alert` — html + text no layout compartilhado

**Aceite:** alerta operacional legível em mobile e desktop.

---

## Fase 4b — Welcome (onboarding)

- [x] `UserMailer#welcome` — html + text no layout compartilhado
- [x] `SendWelcomeEmailJob` — cadastro e-mail/senha + primeiro login Google
- [x] Preview, i18n pt-BR/en/es, specs

**Aceite:** novo usuário recebe e-mail com CTA “Criar meu primeiro evento”; login Google de conta existente não dispara.

---

## Fase 5 — Previews e testes

- [x] `spec/mailers/previews/` — preview de cada mailer (dev: `/rails/mailers`)
- [x] Atualizar specs existentes de mailer (assertions de corpo HTML com fragmentos chave, não snapshot frágil)
- [ ] Verificar entrega com MailCatcher (`MAILCATCHER=1`) e Resend em staging

**Aceite:** previews acessíveis; suite verde; visual smoke em MailCatcher documentado no PR.

---

## Passos manuais

- [x] `bundle install` (premailer-rails)
- [ ] Conferir `MAIL_FROM` e URL do logo em produção (Railway env)
- [ ] Enviar um e-mail real em staging antes de merge

---

## Definição de pronto

- [x] Todos os mailers transacionais usam layout compartilhado
- [x] Multipart html+text em ParticipantMailer e AdminMailer
- [x] Previews registrados
- [x] i18n pt-BR, en, es para novos partials/footer (`config/locales/mailers/shared/`)
- [x] [README.md](./README.md) e [BL-054](./99-backlog.md) atualizados

---

## Referências

- `app/mailers/application_mailer.rb`
- `app/views/layouts/mailer.html.erb`
- `app/mailers/participant_mailer.rb`
- [06a — E-mail wishlist](./06-post-draw-rsvp-wishlist-notifications/06a-wishlist-update-email.md) — consumir este layout ao implementar
- [deploy-railway.md](../guidelines/deploy-railway.md) — `RESEND_API_KEY`, `MAIL_FROM`
