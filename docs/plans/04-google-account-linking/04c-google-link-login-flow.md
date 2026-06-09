# Sub-plano 04c — Fluxo reativo de vinculação no login

**Nº:** 04c  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** aguardando  
**Prioridade:** P2  
**Depende de:** [03 — Landing + Google](../03-landing-google-meet.md) _(fluxo base já existe)_  
**Branch:** `feature/google-account-linking`

Polish do `GoogleAccountLinksController` — sem reescrever o fluxo.

---

## Tarefas

- [ ] Copy: vinculação **não** cria conta nova
- [ ] Link “Esqueci minha senha” na tela de vinculação
- [ ] `session[:google_oauth_link]` com expiração (~10 min)
- [ ] Spec: sessão expirada → alerta + redirect login

**Aceite:** usuário com conta existente entende o fluxo ao clicar “Continuar com Google” no login.
