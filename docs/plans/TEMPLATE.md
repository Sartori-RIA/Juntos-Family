# Plano — <Título>

**Nº:** NN ou NNx _(épico `04/` · sub-plano `04a-…` — ver [README.md](./README.md))_  
**Épico:** _(sub-planos only)_ [NN — Título](./NN-slug/README.md)  
**Arquivo:** `NN-slug/README.md` (épico) ou `NN-slug/NNx-slug.md` (sub-plano)  
**Status:** aguardando  
**GitHub:** _(opcional — ex.: CookieCodeSistemas/juntos-family#NN)_  
**Prioridade:** P0 | P1 | P2 | P3  
**Depende de:** [outros planos](./README.md)  
**Branch:** `feature/<slug>`

---

## Objetivo

Um parágrafo: qual problema resolve e para quem.

---

## Decisões de produto (fechar antes de codar)

| Decisão | Escolha |
|---------|---------|
| … | … |

---

## Fora de escopo

- …

---

## Fase 1 — …

- [ ] Tarefa
- [ ] Tarefa

**Aceite:** …

---

## Passos manuais

- [ ] `bin/rails db:migrate` (quando houver migration)
- [ ] …

---

## Definição de pronto

- [ ] …

---

## Referências

- Caminhos de código, ADRs, docs externos

---

## Legenda (não copiar para planos publicados)

| Campo | Valores |
|-------|---------|
| Header `Status:` | `aguardando` · `em progresso` · `completo` |
| Épico (com sub-planos) | `NN-slug/README.md` + pasta `NN-slug/` |
| Sub-plano | `NN-slug/NNx-slug.md` |
| Plano único | `NN-slug.md` na raiz de `docs/plans/` |
| Backlog | `99-backlog.md` |
| Checkboxes | `[ ]` aguardando · `[~]` em progresso · `[x]` completo |

### Regras

1. Um plano → um branch (`feature/<slug>`) quando houver código.
2. Atualizar checkboxes durante o trabalho; manter [README.md](./README.md) em sync.
3. Passos **manuais** (migrate, deploy) em seção própria — não executar sem pedido explícito.
4. Referências a outros planos: épico `../NN-slug/README.md` · sub-plano `./NNx-slug.md` · raiz `../NN-slug.md`
