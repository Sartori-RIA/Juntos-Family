# Sub-plano 04c — Fluxo reativo de vinculação no login

**Nº:** 04c  
**Épico:** [04 — Vinculação Google](./README.md)  
**Status:** completo  
**Prioridade:** P2  
**Depende de:** [03 — Landing + Google](../03-landing-google-meet.md)  
**Branch:** `feature/google-account-linking`

---

## Tarefas

- [x] Copy: vinculação **não** cria conta nova
- [x] Link “Esqueci minha senha” na tela de vinculação
- [x] `session[:google_oauth_link]` com expiração (~10 min)
- [x] Spec: sessão expirada → alerta + redirect login

**Aceite:** usuário com conta existente entende o fluxo ao clicar “Continuar com Google” no login.
