---
name: open-questions
description: Capture live design questions and rulings in OPEN-QUESTIONS.md as they are made, then distill an approved spec when the design settles. Use when a design discussion produces rulings, open questions, or rejected options.
origin: custom
---

Write each open design question and its ruling to `OPEN-QUESTIONS.md` as it is made.

Create `OPEN-QUESTIONS.md` at the project root lazily, on the first question it needs to hold.

When exploring the codebase, read `GLOSSARY.md` (if it exists) so questions and rulings use the project's domain language, and respect ADRs in the area you're touching.

## Entry format

One entry per question, numbered stably (`#NN`, never reused):

```markdown
## <NN>. <Question>

**Context:** <what forces the decision>

**Ruling:** <the decision and why, or "open">

**Blocked by:** #MM or <external gate>

**Rejected:** <option and why it lost>
```

Omit `Blocked by` when unblocked and `Rejected` when no real alternative was ruled out.

## During the discussion

- **Write as you go.** Add each question when it opens and record its ruling the moment the user answers. Never batch rulings to the end of a round or session.
- **Keep current truth.** Rewrite an entry in place as the discussion moves. When a new ruling replaces an earlier one, record the earlier option under `Rejected` with the reason it lost.
- **Fold, don't fork.** If a new question is the same question as an open entry, fold it into that entry (`folds #NN`) instead of opening a duplicate.
- **Unblock dependents.** When a question settles, check every entry with `Blocked by` pointing at it and revisit those questions against the answer just reached.

## Settlement: approve and store the spec

When `grill-me` reports the frontier empty and the user confirms shared understanding:

1. **Check readiness.** Every entry for the feature has a ruling and none is still blocked. Return to grilling on any gap.
2. **Record qualifying ADRs.** Call the Skill tool with "domain-modeling".
3. **Present the spec in the conversation** using this structure:

   ```markdown
   ## <feature>

   ### Intent

   <restate the user's goal and the problem they are solving in your own words>

   ### Requirements

   - <capability or outcome callers rely on>

   ### Behaviors

   #### <scenario>

   Given <observable starting state>

   When <user or caller action>

   Then <observable result>

   ### Invariants and constraints

   - <exact limits, compatibility, security, and caller-facing contracts>

   ### Acceptance criteria

   - <behavior or requirement> → <pass/fail check, execution surface, and proof required>

   ### Out of scope

   - <explicit exclusion>

   ### Decisions

   - ADR-NNNN: <pointer>
   ```

4. **Approve and build.** Iterate until the user approves the spec, write the exact approved text to `OPEN-QUESTIONS.md`, then point the user at `build-feature <feature>`. New product or behavior rulings return to this register; the user approves spec changes.
5. **Close after review.** Confirm its behaviors live in tests and its qualifying decisions live in ADRs. After the feature passes review, delete its spec section and source entries. Keep `OPEN-QUESTIONS.md` even when no live content remains.
