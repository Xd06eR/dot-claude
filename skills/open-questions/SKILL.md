---
name: open-questions
description: Maintain OPEN-QUESTIONS.md as the project's design register. Use when design questions or rulings arise or change, when a design settles, or when a spec's build passes review.
origin: custom
---

Create `OPEN-QUESTIONS.md` at the project root on its first question, ruling, or approved spec.

When exploring the codebase, read `GLOSSARY.md` (if it exists) so questions and rulings use the project's domain language, and respect ADRs in the area you're touching.

## Entry format

One entry per question. Starting at `#01`, assign one more than the highest number in `OPEN-QUESTIONS.md`, counting the leading number of each entry heading and every `#NN` reference. Once assigned, an entry keeps its number until it is deleted:

```markdown
## <NN>. <Question>

**Context:** <what forces the decision>

**Ruling:** <the decision and why, or "open">

**Depends on:** <all #MM references whose rulings constrain this one>

**Blocked by:** <external gates>

**Rejected:** <option and why it lost>
```

Omit `Depends on` when the entry is independent, `Blocked by` when no external gate blocks it, and `Rejected` when no real alternative was ruled out.

## During the discussion

- **Write as you go.** Add each question when it opens and record its ruling the moment the user answers. Never defer capture to the next round or session.
- **Design module interfaces.** When the shape of an interface is itself in question (how deep the module is, where the seam belongs, what the interface should expose), call the Skill tool with "codebase-design" for the vocabulary. It is the shared source of the module, interface, depth, seam, adapter, leverage and locality terms, and it is a reference to consult, not a session to run.
- **Design for failure.** For designs involving concurrency or external effects, record the failure semantics: idempotency, transaction boundaries, timeouts, cancellation, bounded retries, backpressure, and resource release. Never mask failure with unbounded retries, swallowed errors, or implicit shared state.
- **Keep current truth.** Rewrite an entry in place as the discussion moves. When a new ruling replaces an earlier one, record the earlier option under `Rejected` with the reason it lost.
- **Fold, don't fork.** Reuse an existing entry when it already owns the same design question. To merge duplicate entries, keep the earlier one, move any unique content into it with a `folds #NN` note, update references, and delete the later entry.
- **Propagate rulings.** When a ruling is made or changed, revisit every entry whose `Depends on` names that entry and every live spec whose `Source entries` list includes it. Record the user's revised rulings and rejections. After the user approves a revised spec through Settlement, replace its stored text with the exact newly approved version.

## Settlement: approve and store the spec

Enter Settlement only after the user confirms shared understanding through one of these paths:

- `grill-me` has reached an empty frontier.
- `design-ui` has settled its direction under its own completion criterion.

1. **Check readiness.** Name every source entry whose rulings this spec carries. No source entry or entry in its dependency chain may have `Ruling: "open"` or a `Blocked by` field. Return to grilling for open decisions; wait for external gates.
2. **Record qualifying ADRs.** Call the Skill tool with "domain-modeling".
3. **Present the spec in the conversation** using this structure:

   ```markdown
   ## Spec: <name>

   ### Source entries

   - #NN

   ### Intent

   <restate the user's goal and the problem they are solving in your own words>

   ### Requirements

   - <capability or outcome users or callers rely on>

   ### Behaviors

   #### <scenario name>

   Given <observable starting state>

   When <user or caller action>

   Then <observable result>

   ### Invariants and constraints

   - <exact limits, compatibility, security, and caller-facing contracts>

   ### Acceptance criteria

   - <behavior, requirement, invariant, or constraint> → <pass/fail check, execution surface, and proof required>

   ### Out of scope

   - <explicit exclusion>

   ### ADRs

   - ADR-NNNN: <pointer>
   ```

   Every requirement, invariant, and constraint must map to one or more behaviors or acceptance criteria that cover its stated scope.

   Omit `ADRs` when no ADR governs the spec.

4. **Approve and hand off.** Iterate until the user approves the spec, write the exact approved text to `OPEN-QUESTIONS.md`, then point the user at `implement-spec` with the spec name.

## Close after review

A spec's build passes review only when its behaviors have passing tests, every acceptance criterion is verified on its named execution surface, and its qualifying decisions live in ADRs. Then, with the user's confirmation, delete the spec and any of its source entries not referenced by another live spec or entry. Keep `OPEN-QUESTIONS.md` even when no live content remains.
