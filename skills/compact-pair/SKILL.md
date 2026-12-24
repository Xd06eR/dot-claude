---
name: compact-pair
description: "Produce the compact pair: focus instructions for /compact and a resume prompt for the first message after /compact or /clear."
disable-model-invocation: true
argument-hint: What is the purpose of the work ahead?
origin: custom
---

Serve only the purpose of the work ahead: the current open work, or a user-named purpose to the exclusion of other threads.

With no next task, stop there. If the planned resume prompt and its re-ground sources can restore everything the purpose needs, recommend `/clear` and skip the focus instructions.

## 1. Focus instructions

Write one `Keep:` line with at most 8 semicolon-separated clauses and 120 words. Keep only purpose-relevant details that the resume prompt and its re-ground sources cannot restore: undocumented decisions with compressed rationale, unresolved errors verbatim, and ephemeral constraints. Optionally end with `Focus on X`. Use a positive preserve-list without a `Drop` clause.

Example:

```
Keep: retry backoff capped at 30s for the upstream rate limit; error ECONNRESET from upstream:443 unresolved; legacy webhook path stays enabled until the migration review. Focus on webhook replay.
```

## 2. Resume prompt

Write in the user's voice: "you" = the agent, "I" = the user. Include only:

- Re-ground reads in order.
- The next task and any hard gate (for example, no edits until I approve the plan).
- Action-changing directives absent from loaded instructions and re-ground sources (a warning, an ordering, a method note).

Start at the next action rather than recapping completed work. At most 15 lines including blanks, with blank lines between blocks.

## 3. Present

Present the focus instructions first when present, then the resume prompt, each in one fenced block with a one-line usage note naming the command to run. The focus instructions go to `/compact` as its argument; the resume prompt becomes the first message after `/compact` or `/clear`.
