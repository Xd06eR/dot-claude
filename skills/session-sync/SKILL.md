---
name: session-sync
description: "Sync sessions: §Start re-grounds from TODO.md; §End captures state to TODO.md."
disable-model-invocation: true
argument-hint: <start | end>
origin: custom
---

Bridge two sessions: §Start re-grounds from `TODO.md` at the beginning of one, §End captures state into `TODO.md` before one dies.

Run the section the argument names: `start` → §Start, `end` → §End; the rest of the message is context for that section. A missing or unclear argument runs §Start (read-only apart from the step-1 pull): a mistaken §End is the only irreversible failure here — it rewrites a real resume block into an empty one.

Compaction drops the conversation from context; the transcript stays on disk. Write everything down before compacting anyway; the transcript is a recovery tool, never the plan.

## §Start — starting a session

1. **Check the repo is current.** `git status -sb` and `git log -1 --format='%h %ad %s' --date=relative`. Behind upstream: pull before continuing. A stale read produces confidently wrong state. A pull conflict means local work has diverged from upstream; stop and resolve it with the user before continuing. Uncommitted work elsewhere produces no git signal here; step 2 is the only net.
2. **Read `TODO.md`**, starting at "▶ Next-session resume". Absorb current state, the don't-re-litigate pointers, and the task table.
3. **Treat user context as claims to reconcile.** The user may say what was resolved or decided since the docs were written. Check each claim against the docs and FLAG any mismatch, rather than silently believing either side.
4. **Classify the task table before offering it.** Sort into:
   - **Pickable now** — no gate, no unmet dependency.
   - **Blocked** — name the blocker.
   - **Not due** — a trigger that has not fired; state the current reading against it.
5. **Read any `OPEN-QUESTIONS.md` entry the user names** (#NN) in full before discussing it. Settled entries are deleted once recorded; their decision record lives in `docs/adr/`.
6. **Echo and stop.** Report current state, the classified task list, and what you would pick next with one line of reasoning. Wait for the user's pick before doing any work.

Read enough to echo state accurately, then wait.

## §End — ending a session

1. **Rewrite `TODO.md`'s "▶ Next-session resume" block** per the TODO.md format below. This block is the only part of `TODO.md` that gets rewritten.
2. **Verify ruling capture.** If the session produced design rulings, confirm each one landed in `OPEN-QUESTIONS.md`, an ADR, or `DESIGN.md` for visual decisions.
3. **Cross-check consistency.** Check `TODO.md` against `OPEN-QUESTIONS.md` and any existing `docs/plan/INDEX.md` and `docs/build/INDEX.md` — no gaps, statuses consistent: each feature row names its current phase action (plan / build / review), every actionable register entry (above all BLOCKED ones) has a task row (write the missing ones), and the INDEXes carry no feature the task table lacks, nor the reverse. Before judging any `#NN` reference stale or retiring its row, report what matched: a live entry keeps its row, a settled entry retires with its row, and zero matches (including a missing `OPEN-QUESTIONS.md`) is flagged to the user as unresolved.
4. **Commit and push the captured docs.**
5. **Confirm** the next session has everything it needs, and it is safe to compact or let the session die.

## TODO.md format

The shape, on a project mid-flight (feature rows at three lifecycle stages, plus one general task row):

```markdown
# TODO

## ▶ Next-session resume

- payments-flow is mid-build: webhook-handler in fix round 2 (detail in its ledger)
- auth-flow passed Review; consumables retired
- Next: resume webhook-handler's fix loop
- Don't re-litigate: integer-cent pricing (ADR-0009)

## Tasks

| Pri | Effort | Task | Gate |
|---|---|---|---|
| P0 | medium | payments-flow — build | — |
| P1 | easy | notifications — plan (ADR-0007) | — |
| P1 | hard | search — settle design (#7) | #7 still open |
| P2 | trivial | Sweep stale README badges | — |
```

- The resume block is 3-6 lines of bullets, no prose walls: current state · what just finished · where to resume · don't-re-litigate pointers (ADR refs, never restated).
- **One task per row**, one bounded action each. Open-question items reference their entry (`#NN`).
- **Pri:** P0 critical path (blocks build) · P1 important, do soon · P2 improvement/housekeeping. **Effort:** trivial / easy / medium / hard.
- **Gate is required.** `—` means pickable; anything else names why the row is not pickable (a blocker, or the trigger that has not fired). §Start reads the Gate column to classify. Never infer from prose.
- The task table is edited in place as tasks open and move, and each row is deleted when its task closes (a feature row at Review-pass). Cells stay terse: one bounded action plus its durable pointer (`#NN`, ADR, or ledger); status history lives in the ledger or git.
- Don't-re-litigate decisions are NOT a section here: they live in `docs/adr/`.