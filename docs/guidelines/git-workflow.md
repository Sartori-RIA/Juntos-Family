# Git workflow

Convenções de versionamento para entregas previsíveis e histórico legível.

## Commits

### Formato

- **Idioma:** inglês
- **Estilo:** imperativo, presente (`Add`, `Fix`, `Update` — não `Added`, `Fixes`)
- **Tamanho:** assunto **≤ 50 caracteres**; corpo opcional só se o *porquê* não couber no assunto
- **Uma intenção por commit** — não misturar feature unrelated com refactor

### Exemplos

```
Add Event model and migrations

Fix draw exclusion when only two participants

Update wishlist URL validator for punycode hosts
```

### Evitar

```
WIP
fix stuff
updates
Implement phase 1 partial (events without participants)
```

## Entregas completas — não parciais

### Princípio

Cada unidade de trabalho deve deixar o sistema em **estado utilizável e coerente**. Não entregar metade de uma fase de plano se a outra metade deixa fluxo quebrado ou feature inacessível.

### Definição de "completo"

Uma fatia está completa quando:

1. **Escopo fechado** — todos os itens da seção/fase do plano marcados naquele PR/commits estão feitos
2. **Testes** — lógica nova coberta; suite existente passa
3. **Sem dead ends** — usuário não cai em tela/rota quebrada ou botão que não funciona
4. **Migrável** — migrations rodam; rollback considerado quando destrutivo
5. **Documentação** — ADR/guideline atualizado se a decisão mudou

### O que NÃO fazer

| Anti-padrão | Por quê |
|-------------|---------|
| PR "Part 1 of wishlist" sem CRUD mínimo | Feature inutilizável; review difícil |
| Commitar model sem controller/view do fluxo | Estado inconsistente no `main` |
| Deixar TODO crítico no caminho feliz | Dívida imediata; confunde próximo dev |
| Pular fase do plano e abrir outra | Plano deixa de ser fonte de verdade |

### Fatias permitidas

Dividir trabalho **só** em fronteiras naturais do plano:

- Ex.: Fase 2 (Eventos) inteira antes de Fase 3 (Participantes)
- Ex.: Service + specs completos antes de UI que consome o service — **desde que** a UI entre na mesma entrega da fase, não commits depois

Se uma fase for grande demais, **revisar o plano** e subdividir em subfases explicitamente completas (cada uma com critério de aceite próprio), não em "partes" ad hoc.

## Branches e PRs

- Branch descritiva: `feature/event-crud`, `fix/draw-self-assignment`
- PR alinhado a **uma fase ou subfase completa** do plano ativo
- Descrição do PR: o que foi entregue + como testar (checklist curto)

## Relação com planos

Antes de codificar, identificar a fase em [`docs/plans/`](../plans/) — índice com status em [`docs/plans/README.md`](../plans/README.md). Ao abrir PR:

- Atualizar header `**Status:**` e checkboxes da fase no plano (no mesmo PR)
- Atualizar a coluna Status em [`docs/plans/README.md`](../plans/README.md)
- Se escopo mudou, atualizar plano ou ADR **no mesmo ciclo**, não depois

Plano ativo: [02e — Hardening](../plans/02-cancancan-authorization/02e-authorization-hardening.md). Backlog: [99-backlog.md](../plans/99-backlog.md). Próximo: [04a](../plans/04-google-account-linking/04a-google-link-my-account.md).

### Rastreamento de planos

Convenção adaptada do [uButeco](https://github.com/Sartori-RIA/ubuteco_api/blob/master/docs/plans/README.md):

| Status | Quando usar |
|--------|-------------|
| **aguardando** | Não iniciado ou bloqueado (dependência, ADR, validação) |
| **em progresso** | Código em andamento ou hardening contínuo |
| **completo** | Escopo do plano entregue e utilizável |

**Checkboxes:** `[ ]` aguardando · `[~]` em progresso · `[x]` completo

Novos planos: copiar [`docs/plans/TEMPLATE.md`](../plans/TEMPLATE.md).

### Checklist pré-PR

- [ ] `bin/ci` verde (RuboCop, bundler-audit, Brakeman, testes)
- [ ] Escopo = fase completa do plano
- [ ] Checkboxes e `Status:` do plano atualizados ([plans/README.md](docs/plans/README.md))

Ver também [ruby-rails-standards.md](ruby-rails-standards.md).

## Referências

- [Convenções de idioma](language-conventions.md)
- [AGENTS.md](../../AGENTS.md)
