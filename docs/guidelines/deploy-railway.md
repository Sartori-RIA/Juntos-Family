# Deploy on Railway

Guide to run Juntos Family on [Railway](https://railway.com) with Dockerfile + Postgres.

VPS alternative: [Kamal deploy](../../AGENTS.md#deploy-kamal--postgres) in `AGENTS.md`.

## Prerequisites

- Railway account
- Repository connected to GitHub
- Local `config/master.key` (for `RAILS_MASTER_KEY`)

## 1. Services

1. **Web** — deploy from the repo (Railway detects `railway.toml` + `Dockerfile`)
2. **Postgres** — Railway plugin; bind it to the web service (Railway injects `DATABASE_URL`)

## 2. File storage

### Option A — S3 (recommended for event covers)

With S3, covers **do not** depend on the local volume. Solid Cache, Solid Queue, and Solid Cable still use `storage/` — the volume below is still required for jobs/cache.

| Variable | Description |
|----------|-------------|
| `ACTIVE_STORAGE_SERVICE` | `amazon` |
| `AWS_ACCESS_KEY_ID` | IAM access key |
| `AWS_SECRET_ACCESS_KEY` | IAM secret |
| `AWS_REGION` | e.g. `sa-east-1` (default) |
| `AWS_BUCKET` | Bucket name |
| `AWS_ENDPOINT` | Optional — S3-compatible (R2, MinIO) |
| `AWS_S3_FORCE_PATH_STYLE` | `true` if the provider requires path-style |

**Minimum IAM:** `s3:PutObject`, `s3:GetObject`, `s3:DeleteObject` on the bucket (covers + variants).

**Bucket CORS** (if serving direct URLs in the browser): allow GET from the app domain.

### Option B — Local disk (volume)

Solid Cache, Solid Queue, Solid Cable, and Active Storage (without S3) use files under `storage/`.

In the Railway dashboard (not supported in Config as Code):

1. Web service → **Volumes** → Add Volume
2. Mount path: **`/rails/storage`**

Without a volume, queued jobs are lost on every redeploy. With `ACTIVE_STORAGE_SERVICE=amazon`, covers stay on S3 even without depending on the volume.

## 3. Environment variables

### Required

| Variable | Description |
|----------|-------------|
| `RAILS_MASTER_KEY` | Exact contents of `config/master.key` (32 hex characters) |
| `SECRET_KEY_BASE` | Optional if `RAILS_MASTER_KEY` is correct; otherwise use `bin/rails secret` |
| `DATABASE_URL` | Injected when binding Postgres (or use `DB_*` as in Kamal) |
| `ACTIVE_RECORD_ENCRYPTION_PRIMARY_KEY` | `bin/rails db:encryption:init` |
| `ACTIVE_RECORD_ENCRYPTION_DETERMINISTIC_KEY` | Same |
| `ACTIVE_RECORD_ENCRYPTION_KEY_DERIVATION_SALT` | Same |
| `SOLID_QUEUE_IN_PUMA` | `true` |

### Public URL

| Variable | Description |
|----------|-------------|
| `APP_HOST` | Custom domain — e.g. `juntos-family.com` |
| `RAILWAY_PUBLIC_DOMAIN` | Filled automatically by Railway |

Invite and email links use `APP_HOST` or `RAILWAY_PUBLIC_DOMAIN`.

### `RAILS_MASTER_KEY` and `SECRET_KEY_BASE`

The Docker image **does not include** `config/master.key` (gitignored). Without the correct key, Rails cannot decrypt `credentials.yml.enc` and Devise fails with *"key must be 16 bytes"*.

**Option A — `RAILS_MASTER_KEY` (recommended)**

```bash
# On your Mac, copy the exact value (32 hex, no quotes, no newline):
cat config/master.key | tr -d '\n'
```

Paste it in Railway → Variables → `RAILS_MASTER_KEY`. Common mistakes: extra quotes, spaces, a trailing newline, or a key from another environment/repository.

**Option B — `SECRET_KEY_BASE` (alternative)**

```bash
bin/rails secret
```

Set the output as `SECRET_KEY_BASE` on Railway. The app uses that env before reading `secret_key_base` from credentials.

Use **one** of the two options with a valid value. If both are wrong or missing, boot fails.

### Transactional email (Resend)

Invites and notifications use [Resend](https://resend.com) via **HTTPS API** (not SMTP — Railway blocks port 587 on Free/Hobby plans).

**1. Resend — domain and API key**

1. Create a Resend account
2. **Domains** → add your domain → configure DNS records (SPF, DKIM)
3. **API Keys** → create a key (`re_...`)

**2. Variables on Railway**

| Variable | Description |
|----------|-------------|
| `RESEND_API_KEY` | Resend API key (`re_...`) |
| `MAIL_FROM` | Sender — e.g. `Juntos <marketing@juntos-family.com>` |

The app uses `MAIL_FROM` or the i18n default (`marketing@juntos-family.com`). With `RESEND_API_KEY`, the `:resend` delivery method is configured automatically (`lib/juntos/mail_delivery.rb`). On **Resend**, add the `juntos-family.com` domain under *Domains* (SPF/DKIM) to send as `marketing@juntos-family.com`. The Zoho mailbox is for receiving/replying; production transactional send goes through the Resend API.

**Alternative:** generic SMTP via `SMTP_ADDRESS`, `SMTP_USERNAME`, `SMTP_PASSWORD` (takes priority over Resend).

### Optional

| Variable | Use |
|----------|-----|
| `GOOGLE_OAUTH_CLIENT_ID` / `GOOGLE_OAUTH_CLIENT_SECRET` | Google Sign-In + Meet |
| `SENTRY_DSN` | Error monitoring |
| `ADMIN_ALERT_EMAIL` | DAU-drop alert |
| `ARGON2_SECRET_KEY` | Extra pepper for passwords |

**Event limit:** production applies a max of **3 active events** per organizer (anti-abuse; see [12a](../plans/12-stripe-billing/12a-freemium-entitlements.md)). Do not set `EVENT_LIMIT_DISABLED` on Railway.

Full reference: [`.env.example`](../../.env.example).

## 4. Google OAuth (production)

In Google Cloud Console, register:

- `https://juntos-family.com/users/auth/google_oauth2/callback`
- `https://juntos-family.com/users/auth/google_calendar/callback`

JavaScript origins: `https://juntos-family.com`

See [ADR 0011](../adr/0011-google-oauth-sign-in.md).

## 5. Deploy

1. Push to the branch connected to Railway
2. `railway.toml` `startCommand` uses `/bin/bash -ec '...'` (Railway runs in exec form, with no shell — `&&` needs a wrapper) to run `./bin/prepare-production-databases` and then `./bin/rails server` **without Thruster** — Puma listens on `$PORT` (injected by Railway); Thruster pins port 80 and breaks the health check
3. Do not set `PORT=3000` on Railway — the Railway proxy forwards public traffic (HTTPS) to the container's dynamic `$PORT`; externally you access the service URL, not `:3000`
4. Health check: `GET /up` (configured in `railway.toml`)

## 6. Post-deploy

**Admin:** in the Rails console:

```ruby
User.find_by!(email: "you@email.com").update!(admin: true)
```

Open `/admin`.

## Troubleshooting

| Symptom | Likely cause |
|---------|--------------|
| Boot fails with encryption | Missing `ACTIVE_RECORD_ENCRYPTION_*` |
| `key must be 16 bytes` / health check fails | Incorrect or missing `RAILS_MASTER_KEY` — see section above; or set `SECRET_KEY_BASE` |
| `Blocked host` | Set `APP_HOST` or use a `*.up.railway.app` domain |
| Emails do not send | `RESEND_API_KEY` + `MAIL_FROM` verified in Resend; Railway Hobby blocks SMTP — use the API (`:resend`), not `smtp.resend.com` |
| Jobs lost after redeploy | Volume at `/rails/storage` missing |
| `Could not find table 'solid_queue_recurring_tasks'` | Incomplete or missing queue SQLite on the volume — confirm the volume at `/rails/storage` and that `startCommand` includes `prepare-production-databases`; if it persists, delete `storage/production_queue.sqlite3` and redeploy |
| App starts in logs but `/up` times out | Thruster listens on :80, not `$PORT` — use `./bin/rails server` in `startCommand`; do not force `PORT=3000` |
| OAuth redirect mismatch | URIs in Google Console do not match `APP_HOST` |

## Related files

- [`railway.toml`](../../railway.toml) — build, health check, start command
- [`Dockerfile`](../../Dockerfile) — production image
- [`config/database.yml`](../../config/database.yml) — `DATABASE_URL` or `DB_*`
- [`config/initializers/mail_delivery.rb`](../../config/initializers/mail_delivery.rb) — Resend / SMTP
