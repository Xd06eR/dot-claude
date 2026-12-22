---
name: trim-session-leakage
description: Audit durable text for prose whose vantage is the authoring session rather than the reader at HEAD. Use when reviewing or canonizing docs, comments, or reports. Returns restate-at-HEAD fixes, not bare deletions.
origin: deepseek-harness
---

Session leakage is prose whose vantage is the authoring session rather than the repository at HEAD: it cites artifacts only that session could see, narrates the change instead of the state, or argues with a reviewer who has left. The fix is never deletion alone when a passage carries factual clauses: restate each surviving fact so it stands at HEAD, then delete the transcript around it. A passage carrying none (a bare audit code, control-flow narration) is deleted outright. This skill is guidance, not a script.

## The one test

For every suspect passage ask: **could a reader at HEAD, with no access to the session transcript, PR thread, or uncommitted draft, resolve every reference and verify every claim?** If no, restate the surviving facts from the repository's vantage and delete the rest. If yes, it is not leakage, however historical it sounds. Resolvability only clears the citation: on current-state surfaces (docs, READMEs, comments) a resolvable change story is still narration, and class 3 routes it to its sanctioned home.

## Taxonomy

[examples](references/examples.md) calibrates each class with leaked-to-fixed pairs.

1. **Dead session citations** — `(decision 7)`, `(audit C2)`, `design §4.7`, `plan §1.4`, phase labels (`T4`, `W3`, `P-I`), "the design ledger", "(B ruling)". If the decision has a durable owner, cite it by name and path; otherwise delete the citation and restate its factual clause to stand alone.
2. **Stack and PR vantage** — "a later PR in this stack", "this PR adds", "the previous commit". State the shipped mechanism or the extension point; deferred work moves to a `TODO` marker or an issue reference.
3. **Change narration and version stamps** — "used to", "no longer", "the old X", and indexical stamps ("v1", "this cut", "today", "now" contrasting with a past state). State the present behavior; a fixed regression becomes a present-tense counterfactual ("without X, Y happens"), never repo history ("used to Y").
4. **Review choreography** — "Rejected in review:", "the reviewer confirmed", draft ordinals ("v5 of this note"), round attributions. Keep the surviving decision and rationale as plain fact; delete who said it when.
5. **Reviewer-addressed justification** — "the cast is safe — it simply…", "this is correct because…". A comment arguing its own correctness addresses a reviewer, not a maintainer. State the invariant that makes the code safe, or delete the comment if the code shows it.
6. **Restatement and derivation transcripts** — control-flow narration ("first we X, then we Y"), test walkthroughs, proofs of obvious branches. Delete; keep only a non-obvious contract or invariant.
7. **Hedges and planning residue** — "probably fine for now", "should be enough", deferrals with no marker. Promote to a `TODO`/`FIXME` or restate as the actual bound; delete the hedge.
8. **Authoring-language slips** — untranslated working-language fragments (foreign terms, session separators) in prose whose language is otherwise English. Translate or delete.

## What is not leakage

Unaided citation passes fail in both directions by deleting durable references and keeping dead ones. Apply these keep rules as written; [examples](references/examples.md#keeps) calibrates each:

- **Issue references** — `#1470`, `TODO(name):`, "issue #N owns the follow-up" resolve at HEAD; keep them on any surface.
- **Merged-PR citations in changelogs and postmortems** — sanctioned evidence there; the ban is on a current-state doc adopting one PR's vantage.
- **Suppression justifications** — lint-disable reasons, coverage-ignore reasons, empty-catch explanations are required prose; fix a false reason, never delete it.
- **Counterfactual-present regression pins** — "without X, Y happens", "a naive X would…".
- **Measured bounds** — "(measured: 512 nests ≈ 0.15s)" calibrating a constant; the provenance word is load-bearing.
- **Runtime old/new states** — "the old connection drains before the new one accepts" is runtime lifecycle, not change history.
- **External references that resolve outside the repo by design** — standards sections (RFC 9110 §10.1.5), design-tool frame names; the §-ban covers uncommitted internal drafts, not external standards or committed docs that own their §-numbering.
- **Genre slots and project voice** — a change-story or alternatives-considered section may narrate history ("the first cut shipped X", "Rejected: …"), and project voice may use "we"; indexical stamps ("this cut", "v5 of this note") stay banned everywhere.

## Workflow

1. **Scope explicitly.** Name the surface before auditing; never touch `vendor/`, `node_modules/`, or archived notes. Recorded fixtures and snapshots are derivatives, not prose targets: change the owning source or scenario and regenerate only when an authorized behavior change requires new evidence; never hand-edit the output.
2. **Audit read-only first.** Run the [recall batteries](references/recall-batteries.md), judge every hit semantically, and read the densest prose in scope without a pattern in hand: the batteries over-match by design and under-match by nature. Report the findings before fixing.
3. **Fix owner-first.** Generated text: fix the source or generator and regenerate, never the output. Model- or user-visible strings are behavior, not prose: change them only with owning behavior evidence; otherwise leave them and report the deferral.
4. **Restate before deleting.** Enumerate the passage's propositions and check the [overcorrection traps](references/examples.md#overcorrection-traps): trims that flip an obligation into an endorsement, promote a hypothetical to a shipped feature, delete a true fact with the transcript, or drop the evidence source.
5. **Verify.** Re-run the batteries expecting only sanctioned keeps and quoted evidence; confirm every remaining citation resolves at HEAD.

## Scope

Applies to durable text: docs, comments, reports, commit messages. Conversation is exempt. CLAUDE.md's "Write for the class, not the occasion" owns the principle; this skill is the audit instrument. Quoted evidence keeps its original voice: fix the prose around it, never the quote.
