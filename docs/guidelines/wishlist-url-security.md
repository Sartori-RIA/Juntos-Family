# Segurança de URLs na wishlist

Implementação detalhada de [ADR 0008](../adr/0008-wishlist-open-url-policy.md).

## Objetivo

Aceitar links de **qualquer loja** legítima, bloqueando URLs que possam prejudicar visitantes ou a plataforma.

## Princípio central

O Juntos **nunca baixa, executa nem faz preview server-side** de URLs de wishlist no MVP. Apenas valida, persiste e renderiza link de saída. Isso elimina vetores como scripts `.sh` hospedados sendo executados **no servidor** — o risco restante é o **clique do usuário**, mitigado por validação + atributos seguros no HTML.

## Validação na entrada (obrigatório)

Serviço sugerido: `app/services/wishlist/url_safety_validator.rb`

### Esquemas permitidos

- `https://` — **preferencial e recomendado**
- `http://` — permitido com aviso opcional na UI ("link não seguro"); considerar bloquear em produção futura

### Esquemas bloqueados (rejeitar)

```
javascript:  data:  file:  vbscript:  blob:  about:
```

### Host bloqueados

- `localhost`, `127.0.0.1`, `0.0.0.0`
- IPs privados e link-local (SSRF / phishing interno): `10.x`, `172.16–31.x`, `192.168.x`, `169.254.x`
- IPv6 loopback e unique local

### Extensões de path bloqueadas

Case-insensitive, no path ou último segmento:

```
.sh .bash .bat .cmd .com .exe .msi .ps1 .vbs .js .jar
.apk .app .deb .rpm .dmg .pkg .iso .img .scr .pif .cpl
.php .asp .aspx .jsp .cgi  (quando claramente arquivo, não rota de produto)
```

**Nota:** rotas de loja sem extensão (ex.: `/produto/123`) passam. Bloqueio foca em **download executável** ou script.

### Outras regras

| Regra | Detalhe |
|-------|---------|
| Tamanho máximo | 2048 caracteres |
| Credenciais em URL | Rejeitar `user:pass@host` |
| Fragmentos suspeitos | Normalizar; não executar |
| Punycode / IDN | Permitir se host válido; log para revisão se homograph suspeito |
| Redirecionamento via Juntos | **Proibido** — não implementar `/redirect?url=` genérico |
| Query obfuscation | Não expandir encurtadores server-side no MVP |

### Mensagens ao usuário (pt-BR via I18n)

- URL inválida → "Link inválido. Use um endereço de loja começando com https://"
- Esquema bloqueado → "Este tipo de link não é permitido"
- Extensão bloqueada → "Links para arquivos executáveis não são permitidos"
- Host bloqueado → "Este endereço não é permitido"

## Renderização na saída (obrigatório)

```erb
<%= link_to display_text, item.url,
      target: "_blank",
      rel: "noopener noreferrer nofollow",
      referrerpolicy: "no-referrer" %>
```

- **Nunca** `link_to` com `data:`, `javascript:` ou URL não revalidada
- Revalidar URL ao renderizar (ou garantir que DB só contém URLs já validadas)
- Escapar texto de exibição; URL só via helper que sanitiza

## Afiliados (pós-validação)

Marketplaces com programa de afiliado (ML, Shopee, Amazon BR) recebem transformação **após** passar no `UrlSafetyValidator`. Lojas genéricas: URL original validada, sem afiliado.

Ver [ADR 0004](../adr/0004-brazil-marketplace-priority.md) — escopo **somente afiliado**, não aceitação de URL.

## Observabilidade

- Log estruturado (sem PII): `url_rejected`, motivo (`blocked_scheme`, `blocked_extension`, …)
- Métrica: taxa de rejeição por motivo
- Rate limit na criação de itens por participante (anti-abuse)

## Testes (obrigatório)

Fixtures em `test/fixtures/wishlist_urls.yml` ou inline:

| URL | Esperado |
|-----|----------|
| `https://www.magazineluiza.com.br/produto/123` | aceito |
| `https://loja.example.com/item` | aceito |
| `javascript:alert(1)` | rejeitado |
| `https://evil.com/malware.sh` | rejeitado |
| `http://127.0.0.1/item` | rejeitado |
| `https://mercadolivre.com.br/...` | aceito |

## Referências

- [ADR 0008](../adr/0008-wishlist-open-url-policy.md)
- [ADR 0006](../adr/0006-mvp-product-scope.md)
- OWASP — [Unvalidated Redirects and Forwards](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/11-Client-side_Testing/04-Testing_for_Client-side_URL_Redirect)
