# Git workflow

Versioning conventions for predictable deliveries and a readable history.

## Commits

### Format

- **Language:** English
- **Style:** imperative, present tense (`Add`, `Fix`, `Update` — not `Added`, `Fixes`)
- **Length:** subject **≤ 50 characters**; optional body only if the *why* does not fit in the subject
- **One intent per commit** — do not mix an unrelated feature with a refactor

### Examples

```
Add Event model and migrations

Fix draw exclusion when only two participants

Update wishlist URL validator for punycode hosts
```

### Avoid

```
WIP
fix stuff
updates
Implement phase 1 partial (events without participants)
```

## Complete deliveries — not partial ones

### Principle

Each unit of work should leave the system in a **usable, coherent state**. Do not ship half of a plan phase if the other half leaves a broken flow or an inaccessible feature.

### Definition of "done"

A slice is complete when:

1. **Closed scope** — every item in that plan section/phase marked in the PR/commits is finished
2. **Tests** — new logic is covered; the existing suite passes
3. **No dead ends** — the user does not land on a broken screen/route or a button that does nothing
4. **Migratable** — migrations run; rollback is considered when destructive
5. **Documentation** — ADR/guideline updated if the decision changed

### What NOT to do

| Anti-pattern | Why |
|--------------|-----|
| PR "Part 1 of wishlist" without a minimum CRUD | Feature unusable; hard to review |
| Commit a model without the flow's controller/view | Inconsistent state on `main` |
| Leave a critical TODO on the happy path | Immediate debt; confuses the next developer |
| Skip a plan phase and start another | The plan stops being the source of truth |

### Allowed slices

Split work **only** at natural plan boundaries:

- e.g. all of Phase 2 (Events) before Phase 3 (Participants)
- e.g. complete service + specs before the UI that consumes the service — **as long as** the UI ships in the same phase delivery, not in later commits

If a phase is too large, **revise the plan** and split it into explicitly complete sub-phases (each with its own acceptance criteria), not ad hoc "parts."

## Branches and PRs

- Descriptive branch: `feature/event-crud`, `fix/draw-self-assignment`
- PR aligned to **one complete phase or sub-phase** of the active plan
- PR description: what shipped + how to test (short checklist)

## Relationship to plans

Before coding, identify the phase in [`docs/plans/`](../plans/) — status index in [`docs/plans/README.md`](../plans/README.md). When opening a PR:

- Update the `**Status:**` header and the phase checkboxes in the plan (in the same PR)
- Update the Status column in [`docs/plans/README.md`](../plans/README.md)
- If scope changed, update the plan or ADR **in the same cycle**, not later

Active plan: [02e — Hardening](../plans/02-cancancan-authorization/02e-authorization-hardening.md). Backlog: [99-backlog.md](../plans/99-backlog.md). Next: [04a](../plans/04-google-account-linking/04a-google-link-my-account.md).

### Plan tracking

Convention adapted from [uButeco](https://github.com/Sartori-RIA/ubuteco_api/blob/master/docs/plans/README.md):

| Status | When to use |
|--------|-------------|
| **waiting** | Not started or blocked (dependency, ADR, validation) |
| **in progress** | Code in progress or ongoing hardening |
| **done** | Plan scope delivered and usable |

**Checkboxes:** `[ ]` waiting · `[~]` in progress · `[x]` done

New plans: copy [`docs/plans/TEMPLATE.md`](../plans/TEMPLATE.md).

### Pre-PR checklist

- [ ] `bin/ci` green (RuboCop, bundler-audit, Brakeman, tests)
- [ ] Scope = complete plan phase
- [ ] Plan checkboxes and `Status:` updated ([plans/README.md](docs/plans/README.md))

See also [ruby-rails-standards.md](ruby-rails-standards.md).

## References

- [Language conventions](language-conventions.md)
- [AGENTS.md](../../AGENTS.md)
