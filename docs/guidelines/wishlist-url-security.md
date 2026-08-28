# Wishlist URL security

Detailed implementation of [ADR 0008](../adr/0008-wishlist-open-url-policy.md).

## Goal

Accept links from **any legitimate store**, blocking URLs that could harm visitors or the platform.

## Central principle

Juntos **never downloads, executes, or server-side-previews** wishlist URLs in the MVP. It only validates, persists, and renders an outbound link. That eliminates vectors such as hosted `.sh` scripts being executed **on the server** — the remaining risk is the **user click**, mitigated by validation + secure HTML attributes.

## Input validation (required)

Suggested service: `app/services/wishlist/url_safety_validator.rb`

### Allowed schemes

- `https://` — **preferred and recommended**
- `http://` — allowed with an optional UI warning ("insecure link"); consider blocking in a future production hardening

### Blocked schemes (reject)

```
javascript:  data:  file:  vbscript:  blob:  about:
```

### Blocked hosts

- `localhost`, `127.0.0.1`, `0.0.0.0`
- Private and link-local IPs (SSRF / internal phishing): `10.x`, `172.16–31.x`, `192.168.x`, `169.254.x`
- IPv6 loopback and unique local

### Blocked path extensions

Case-insensitive, in the path or last segment:

```
.sh .bash .bat .cmd .com .exe .msi .ps1 .vbs .js .jar
.apk .app .deb .rpm .dmg .pkg .iso .img .scr .pif .cpl
.php .asp .aspx .jsp .cgi  (when clearly a file, not a product route)
```

**Note:** store routes with no extension (e.g. `/produto/123`) pass. Blocking focuses on an **executable download** or script.

### Other rules

| Rule | Detail |
|------|--------|
| Maximum length | 2048 characters |
| Credentials in URL | Reject `user:pass@host` |
| Suspicious fragments | Normalize; do not execute |
| Punycode / IDN | Allow if the host is valid; log for review if a homograph looks suspicious |
| Redirect via Juntos | **Forbidden** — do not implement a generic `/redirect?url=` |
| Query obfuscation | Do not expand shorteners server-side in the MVP |

### User messages (pt-BR via I18n)

- Invalid URL → "Link inválido. Use um endereço de loja começando com https://"
- Blocked scheme → "Este tipo de link não é permitido"
- Blocked extension → "Links para arquivos executáveis não são permitidos"
- Blocked host → "Este endereço não é permitido"

## Output rendering (required)

```erb
<%= link_to display_text, item.url,
      target: "_blank",
      rel: "noopener noreferrer nofollow",
      referrerpolicy: "no-referrer" %>
```

- **Never** `link_to` with `data:`, `javascript:`, or a URL that was not revalidated
- Revalidate the URL when rendering (or guarantee the DB only contains already-validated URLs)
- Escape display text; URL only via a helper that sanitizes

## Affiliates (post-validation)

Marketplaces with an affiliate program (ML, Shopee, Amazon BR) get transformation **after** passing `UrlSafetyValidator`. Generic stores: original validated URL, no affiliate.

See [ADR 0004](../adr/0004-brazil-marketplace-priority.md) — **affiliate-only** scope, not URL acceptance.

## Observability

- Structured log (no PII): `url_rejected`, reason (`blocked_scheme`, `blocked_extension`, …)
- Metric: rejection rate by reason
- Rate limit item creation per participant (anti-abuse)

## Tests (required)

Fixtures in `test/fixtures/wishlist_urls.yml` or inline:

| URL | Expected |
|-----|----------|
| `https://www.magazineluiza.com.br/produto/123` | accepted |
| `https://loja.example.com/item` | accepted |
| `javascript:alert(1)` | rejected |
| `https://evil.com/malware.sh` | rejected |
| `http://127.0.0.1/item` | rejected |
| `https://mercadolivre.com.br/...` | accepted |

## References

- [ADR 0008](../adr/0008-wishlist-open-url-policy.md)
- [ADR 0006](../adr/0006-mvp-product-scope.md)
- OWASP — [Unvalidated Redirects and Forwards](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/11-Client-side_Testing/04-Testing-for-Client-side-URL-Redirect)
