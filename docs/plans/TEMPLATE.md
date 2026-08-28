# Plan — <Title>

**#:** NN or NNx _(epic `04/` · sub-plan `04a-…` — see [README.md](./README.md))_  
**Epic:** _(sub-plans only)_ [NN — Title](./NN-slug/README.md)  
**File:** `NN-slug/README.md` (epic) or `NN-slug/NNx-slug.md` (sub-plan)  
**Status:** waiting  
**GitHub:** _(optional — e.g. CookieCodeSistemas/juntos-family#NN)_  
**Priority:** P0 | P1 | P2 | P3  
**Depends on:** [other plans](./README.md)  
**Branch:** `feature/<slug>`

---

## Goal

One paragraph: which problem it solves and for whom.

---

## Product decisions (close before coding)

| Decision | Choice |
|----------|--------|
| … | … |

---

## Out of scope

- …

---

## Phase 1 — …

- [ ] Task
- [ ] Task

**Acceptance:** …

---

## Manual steps

- [ ] `bin/rails db:migrate` (when there is a migration)
- [ ] …

---

## Definition of done

- [ ] …

---

## References

- Code paths, ADRs, external docs

---

## Legend (do not copy into published plans)

| Field | Values |
|-------|--------|
| Header `Status:` | `waiting` · `in progress` · `done` |
| Epic (with sub-plans) | `NN-slug/README.md` + folder `NN-slug/` |
| Sub-plan | `NN-slug/NNx-slug.md` |
| Single plan | `NN-slug.md` at the root of `docs/plans/` |
| Backlog | `99-backlog.md` |
| Checkboxes | `[ ]` waiting · `[~]` in progress · `[x]` done |

### Rules

1. One plan → one branch (`feature/<slug>`) when there is code.
2. Update checkboxes during the work; keep [README.md](./README.md) in sync.
3. **Manual** steps (migrate, deploy) in their own section — do not run without an explicit request.
4. References to other plans: epic `../NN-slug/README.md` · sub-plan `./NNx-slug.md` · root `../NN-slug.md`
