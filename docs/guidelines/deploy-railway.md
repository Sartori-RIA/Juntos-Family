# Deploy no Railway

Guia para subir o Juntos Family no [Railway](https://railway.com) com Dockerfile + Postgres.

Alternativa VPS: [Deploy Kamal](../../AGENTS.md#deploy-kamal--postgres) em `AGENTS.md`.

## Pré-requisitos

- Conta Railway
- Repositório conectado ao GitHub
- `config/master.key` local (para `RAILS_MASTER_KEY`)

## 1. Serviços

1. **Web** — deploy a partir do repo (Railway detecta `railway.toml` + `Dockerfile`)
2. **Postgres** — plugin Railway; vincule ao serviço web (Railway injeta `DATABASE_URL`)

## 2. Armazenamento de arquivos

### Opção A — S3 (recomendado para capas de evento)

Com S3, as capas **não** dependem do volume local. Solid Cache, Solid Queue e Solid Cable continuam em `storage/` — o volume abaixo ainda é necessário para jobs/cache.

| Variável | Descrição |
|----------|-----------|
| `ACTIVE_STORAGE_SERVICE` | `amazon` |
| `AWS_ACCESS_KEY_ID` | IAM access key |
| `AWS_SECRET_ACCESS_KEY` | IAM secret |
| `AWS_REGION` | Ex.: `sa-east-1` (default) |
| `AWS_BUCKET` | Nome do bucket |
| `AWS_ENDPOINT` | Opcional — S3-compatible (R2, MinIO) |
| `AWS_S3_FORCE_PATH_STYLE` | `true` se o provider exigir path-style |

**IAM mínimo:** `s3:PutObject`, `s3:GetObject`, `s3:DeleteObject` no bucket (capas + variants).

**CORS no bucket** (se servir URLs diretas no browser): permitir GET do domínio do app.

### Opção B — Disco local (volume)

Solid Cache, Solid Queue, Solid Cable e Active Storage (sem S3) usam arquivos em `storage/`.

No dashboard Railway (não há suporte em Config as Code):

1. Serviço web → **Volumes** → Add Volume
2. Mount path: **`/rails/storage`**

Sem volume, jobs enfileirados se perdem a cada redeploy. Com `ACTIVE_STORAGE_SERVICE=amazon`, capas ficam no S3 mesmo sem depender do volume.

## 3. Variáveis de ambiente

### Obrigatórias

| Variável | Descrição |
|----------|-----------|
| `RAILS_MASTER_KEY` | Conteúdo exato de `config/master.key` (32 caracteres hex) |
| `SECRET_KEY_BASE` | Opcional se `RAILS_MASTER_KEY` estiver correto; senão use `bin/rails secret` |
| `DATABASE_URL` | Injetada ao vincular Postgres (ou use `DB_*` como no Kamal) |
| `ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY` | `bin/rails db:encryption:init` |
| `ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY` | Idem |
| `ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT` | Idem |
| `SOLID_QUEUE_IN_PUMA` | `true` |

### URL pública

| Variável | Descrição |
|----------|-----------|
| `APP_HOST` | Domínio customizado — ex.: `juntos-family.com` |
| `RAILWAY_PUBLIC_DOMAIN` | Preenchida automaticamente pelo Railway |

Links de convite e e-mail usam `APP_HOST` ou `RAILWAY_PUBLIC_DOMAIN`.

### `RAILS_MASTER_KEY` e `SECRET_KEY_BASE`

A imagem Docker **não inclui** `config/master.key` (gitignored). Sem a chave correta, o Rails não decripta `credentials.yml.enc` e o Devise falha com *"key must be 16 bytes"*.

**Opção A — `RAILS_MASTER_KEY` (recomendado)**

```bash
# No seu Mac, copie o valor exato (32 hex, sem aspas, sem newline):
cat config/master.key | tr -d '\n'
```

Cole no Railway → Variables → `RAILS_MASTER_KEY`. Erros comuns: aspas extras, espaço, quebra de linha, ou chave de outro ambiente/repositório.

**Opção B — `SECRET_KEY_BASE` (alternativa)**

```bash
bin/rails secret
```

Defina o output como `SECRET_KEY_BASE` no Railway. O app usa essa env antes de ler `secret_key_base` das credentials.

Use **uma** das duas opções com valor válido. Se ambas estiverem erradas ou ausentes, o boot falha.

### E-mail transacional (Resend)

Convites e notificações usam [Resend](https://resend.com) via **API HTTPS** (não SMTP — Railway bloqueia porta 587 em planos Free/Hobby).

**1. Resend — domínio e API key**

1. Crie conta no Resend
2. **Domains** → adicione seu domínio → configure os registros DNS (SPF, DKIM)
3. **API Keys** → crie uma key (`re_...`)

**2. Variáveis no Railway**

| Variável | Descrição |
|----------|-----------|
| `RESEND_API_KEY` | API key do Resend (`re_...`) |
| `MAIL_FROM` | Remetente — ex.: `Juntos <marketing@juntos-family.com>` |

O app usa `MAIL_FROM` ou o default i18n (`marketing@juntos-family.com`). Com `RESEND_API_KEY`, o delivery method `:resend` é configurado automaticamente (`lib/juntos/mail_delivery.rb`). No **Resend**, adicione o domínio `juntos-family.com` em *Domains* (SPF/DKIM) para enviar com `marketing@juntos-family.com`. A caixa Zoho é para receber/responder; o envio transacional em produção passa pela API Resend.

**Alternativa:** SMTP genérico via `SMTP_ADDRESS`, `SMTP_USERNAME`, `SMTP_PASSWORD` (tem prioridade sobre Resend).

### Opcionais

| Variável | Uso |
|----------|-----|
| `GOOGLE_OAUTH_CLIENT_ID` / `GOOGLE_OAUTH_CLIENT_SECRET` | Login Google + Meet |
| `SENTRY_DSN` | Monitoramento de erros |
| `ADMIN_ALERT_EMAIL` | Alerta de queda de DAU |
| `ARGON2_SECRET_KEY` | Pepper extra para senhas |

**Limite de eventos:** produção aplica máx. **3 eventos ativos** por organizador (anti-abuso; ver [12a](../plans/12-stripe-billing/12a-freemium-entitlements.md)). Não defina `EVENT_LIMIT_DISABLED` no Railway.

Referência completa: [`.env.example`](../../.env.example).

## 4. Google OAuth (produção)

No Google Cloud Console, cadastre:

- `https://juntos-family.com/users/auth/google_oauth2/callback`
- `https://juntos-family.com/users/auth/google_calendar/callback`

JavaScript origins: `https://juntos-family.com`

Ver [ADR 0011](../adr/0011-google-oauth-sign-in.md).

## 5. Deploy

1. Push na branch conectada ao Railway
2. `railway.toml` `startCommand` usa `/bin/bash -ec '...'` (Railway executa em exec form, sem shell — `&&` precisa de wrapper) para rodar `./bin/prepare-production-databases` e depois `./bin/rails server` **sem Thruster** — Puma escuta em `$PORT` (injetado pelo Railway); Thruster fixa porta 80 e quebra o health check
3. Não defina `PORT=3000` no Railway — o proxy do Railway encaminha tráfego público (HTTPS) para a porta dinâmica `$PORT` do container; externamente você acessa pela URL do serviço, não `:3000`
4. Health check: `GET /up` (configurado em `railway.toml`)

## 6. Pós-deploy

**Admin:** no console Rails:

```ruby
User.find_by!(email: "seu@email.com").update!(admin: true)
```

Acesse `/admin`.

## Troubleshooting

| Sintoma | Causa provável |
|---------|----------------|
| Boot falha com encryption | Faltam `ACTIVE_RECORD_ENCRYPTION_*` |
| `key must be 16 bytes` / health check falha | `RAILS_MASTER_KEY` incorreto ou ausente — ver seção acima; ou defina `SECRET_KEY_BASE` |
| `Blocked host` | Defina `APP_HOST` ou use domínio `*.up.railway.app` |
| E-mails não saem | `RESEND_API_KEY` + `MAIL_FROM` verificado no Resend; Railway Hobby bloqueia SMTP — use API (`:resend`), não `smtp.resend.com` |
| Jobs perdidos após redeploy | Volume em `/rails/storage` ausente |
| `Could not find table 'solid_queue_recurring_tasks'` | SQLite de fila incompleto ou ausente no volume — confirme volume em `/rails/storage` e que `startCommand` inclui `prepare-production-databases`; se persistir, apague `storage/production_queue.sqlite3` e redeploy |
| App sobe nos logs mas `/up` timeout | Thruster escuta :80, não `$PORT` — use `./bin/rails server` no `startCommand`; não force `PORT=3000` |
| OAuth redirect mismatch | URIs no Google Console não batem com `APP_HOST` |

## Arquivos relacionados

- [`railway.toml`](../../railway.toml) — build, health check, start command
- [`Dockerfile`](../../Dockerfile) — imagem de produção
- [`config/database.yml`](../../config/database.yml) — `DATABASE_URL` ou `DB_*`
- [`config/initializers/mail_delivery.rb`](../../config/initializers/mail_delivery.rb) — Resend / SMTP
