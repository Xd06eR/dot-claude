---
name: compact-pair
description: "Produce the pre-compact prompt pair: a custom /compact instruction and a post-compact resume prompt."
disable-model-invocation: true
argument-hint: What will the next session be used for?
origin: custom
---

## 1. Compact instruction

Serve only the next session's purpose: the invocation argument, or current open work when omitted. A user-named purpose excludes other threads.

If the planned resume prompt and its re-ground sources can restore everything the purpose needs, recommend `/clear`; skip this section, or stop if no resume prompt is needed.

Write one `Keep:` line with at most 8 semicolon-separated clauses and 120 words. Keep only purpose-relevant details that the resume prompt and its re-ground sources cannot restore: undocumented decisions with compressed rationale, unresolved errors verbatim, and ephemeral constraints. Optionally end with `Focus on X`. Use a positive preserve-list without a Drop clause.

## 2. Resume prompt

Write in the user's voice: "you" = the agent, "I" = the user. Include only:

- Re-ground reads in order.
- The next task and any hard gate.
- Add only action-changing directives absent from loaded instructions and re-ground sources.

Start at the next action rather than recapping completed work. At most 15 lines including blanks, with blank lines between blocks.

## 3. Present

Present the compact instruction first when present, then the resume prompt, each in one fenced block with a one-line usage note. The compact instruction goes into `/compact`'s custom-instruction field; the resume prompt becomes the first message after `/compact` or `/clear`.
