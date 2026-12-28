---
name: to-spec
description: "Turn the settled design or the current conversation into a spec and store it in OPEN-QUESTIONS.md: no interview, just synthesis."
disable-model-invocation: true
origin: mattpocock
---

This skill takes the current conversation context and codebase understanding and produces a spec. Do NOT interview the user; just synthesize what you already know.

1. **Explore the repo** to understand the current state of the codebase, if you haven't already. Use the project's domain glossary vocabulary throughout the spec, and respect any ADRs in the area you're touching.
2. **Check the source.** When the work came through `open-questions`, name every source entry whose rulings this spec carries: no source entry or entry in its dependency chain may have `Ruling: "open"` or a `Blocked by` field; return to grilling for open decisions, and wait for external gates. When there is no register, synthesize from the conversation directly.
3. **Sketch the test seams.** Prefer existing seams to new ones, at the highest point possible; the fewer seams across the codebase the better, and the ideal number is one. Check with the user that these seams match their expectations.
4. **Record qualifying ADRs.** Call the Skill tool with "domain-modeling".
5. **Write the spec draft** to `OPEN-QUESTIONS.md`, creating the file at the project root if it does not exist, using this structure:

   ```markdown
   ## Spec: <name>

   **Status:** draft

   ### Source entries

   - #NN

   ### Intent

   <restate what you think the user's goal is and the problem they are solving, in your own words>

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

   Every requirement, invariant, and constraint must map to one or more behaviors or acceptance criteria that cover its stated scope. Describe decisions, not locations: no file paths or code snippets, except a prototype-produced snippet that encodes a decision more precisely than prose can, trimmed to the decision-rich parts and noted as from a prototype.

   Omit `Source entries` when the spec draws on no register entries. Omit `ADRs` when no ADR governs the spec.

6. **Iterate to approval.** Revise the draft in place until the user approves it, change `**Status:**` to `approved`, then point the user at the `implement-spec` skill with the spec name.
