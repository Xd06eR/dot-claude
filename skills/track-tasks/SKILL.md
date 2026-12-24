---
name: track-tasks
description: Update TODO.md with current task state, then prepare the compact pair.
disable-model-invocation: true
argument-hint: "[new-tasks]"
origin: custom
---

1. **Update `TODO.md` at the project root.** At session end, reconcile its task table with the current session's outcomes: add newly opened tasks, update changed rows, and delete rows for closed tasks. Leave unrelated rows unchanged.
2. **Prepare the compact pair.** Read [`compact-pair`](../compact-pair/SKILL.md) and follow it.

## TODO.md format

```markdown
# TODO

## Tasks

| Pri | Effort | Task | Gate |
|---|---|---|---|
| P0 | medium | Make webhook replay pass at its API seam | — |
| P1 | easy | Settle notification retries (#08) | #08 open |
| P2 | trivial | Sweep stale README badges | — |
```

- **One task per row.** Keep each action bounded and each cell terse. `#NN` (`OPEN-QUESTIONS.md` entry) and `ADR-NNNN` references are opaque pointers.
- **Pri:** P0 critical path · P1 important, do soon · P2 improvement/housekeeping. **Effort:** trivial / easy / medium / hard.
- **Gate is required.** `—` means pickable; anything else names a blocker or an unmet trigger.
