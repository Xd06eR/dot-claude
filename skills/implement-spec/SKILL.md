---
name: implement-spec
description: Implement an approved spec with exploration, implementer, and merger subagents.
disable-model-invocation: true
argument-hint: <spec>
origin: mattpocock
---

Implement the named approved spec and all its requirements. Read the spec and its source entries in `OPEN-QUESTIONS.md`; a missing spec stops the build.

Ground the **task graph** in the implicated code and tests. When exploring the codebase, read `GLOSSARY.md` (if it exists) so questions, interfaces, and test names use the project's domain language, and respect ADRs in the area you're touching. For visual or UI work, read `DESIGN.md` when present and change it only with explicit user approval.

Derive an internal **task graph** of independently verifiable vertical slices with blocking relationships. The **frontier** is every slice whose blockers are complete. Create no ticket files.

Delegate all hands-on work, including debugging, to fresh-context subagents. Communicate primarily through **context pointers** to the spec, source entries, research notes, and previous commits instead of duplicating their contents. Give exploration, implementer, and merger subagents pointers to the relevant `GLOSSARY.md`, ADR, and `DESIGN.md` sections.

Run independent **implementer subagents** in the background where possible.

## Steps

1. Present the internal task graph and a proposed dispatch budget: fresh dispatches per role and the maximum number of concurrent implementers. The user approves the graph and both limits once. Exceeding either limit or changing scope requires new approval. Resuming an existing subagent does not consume a fresh dispatch.

2. (optional) Within the approved budget, use an **exploration subagent** for relevant codebase files or external documentation. Write any notes in the project's `.scratch/` directory and give future subagents its absolute path. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create an **integration branch** and check it out in a separate, clean worktree. Record its starting commit for the final review.

4. Use a fresh **implementer subagent** for each slice, each in its own worktree on its own branch. Each implementer subagent:
   - starts from the **integration branch** without resetting existing work;
   - calls the Skill tool with "tdd" for behavior changes.

   The main agent verifies each completed slice in its worktree, then presents the branch for user review. Commit approved branches.

5. After an approved slice is committed, merge its branch into the **integration branch** with a **merger subagent** using `git merge --no-ff --no-commit`. The merger resolves seams and runs integration checks. Present the merge result for user review and commit it before the next merge into integration.

6. When an integration merge is committed and advances the **frontier**, dispatch fresh **implementer subagents** for the newly unblocked slices within the approved dispatch count and concurrency limit. Parallel slices must have disjoint write scopes and stable shared contracts.

7. After all slices are integrated, verify every acceptance criterion on its named execution surface, then call the Skill tool with "code-review" on the **integration branch** against its starting point. Give every finding a disposition: fix confirmed defects; rule a judgement call inapplicable only with its reason. Apply fixes in a single fresh **implementer subagent** in the integration worktree on the **integration branch**, within the approved budget. Rerun the affected checks and call the Skill tool with "code-review" again on the fix diff. Repeat this fix-and-review cycle within the approved budget until no confirmed defect remains unfixed; exceeding the budget requires new approval.

8. Present any remaining fix diff on the **integration branch** for user review and commit it. Report the integration branch.

9. After confirming the implementer and integration worktrees are clean, clean them up.
