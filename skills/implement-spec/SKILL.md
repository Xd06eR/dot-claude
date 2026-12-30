---
name: implement-spec
description: Implement an approved spec with exploration, implementer, merger, and fixer subagents.
disable-model-invocation: true
argument-hint: <spec>
origin: mattpocock
---

Implement the named approved spec and all its requirements. Read the spec and its `Source entries` list in `OPEN-QUESTIONS.md`.

The goal is the entire spec implemented on a single **integration branch**.

Ground the **task graph** in the implicated code and tests. When exploring the codebase, read `GLOSSARY.md` (if it exists) so interfaces and test names use the project's domain language, and respect ADRs in the area you're touching. For visual or UI work, read `DESIGN.md` when present and change it only with explicit user approval.

Derive an internal **task graph** of independently verifiable vertical slices with blocking relationships. The **frontier** is every slice whose blockers are complete.

Delegate all hands-on work, including debugging, to subagents, each started with a fresh context window.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, `Source entries`, research notes, and previous commits. Don't duplicate information already available via pointers. Give **exploration**, **implementer**, **merger**, and **fixer** subagents pointers to the relevant `GLOSSARY.md`, ADR, and `DESIGN.md` sections.

**Implementer subagents** should be run in the background where possible for maximum concurrency.

## Steps

1. Present the **task graph** and the dispatch plan, with each slice's seams under test, and wait for the user to confirm the seams.

2. (optional) Use an **exploration subagent** for relevant codebase files or external documentation. Have it write any notes in the project's `.scratch/` directory; give future subagents the notes' absolute path. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create the **integration branch** and check it out. Write its starting commit to the project's `.scratch/` for the code review.

4. Use a fresh **implementer subagent** for each slice, each in its own worktree on its own branch, and give it the slice's confirmed seams in the dispatch prompt. Each **implementer subagent**:
   - confirms its worktree is based on the **integration branch** before starting, and rebases onto it if not;
   - calls the Skill tool with "tdd" to build the slice;
   - calls the Skill tool with "diagnosing-bugs" for a hard bug that resists the red-green loop;
   - rebases its own branch onto the **integration branch** tip and reruns the full test suite before reporting done

5. Use one **merger subagent**, resumed for every merge. Once an **implementer subagent** completes, the merger merges the slice's work to the **integration branch** using `--ff-only`; when the merge would not fast-forward, the slice goes back to its **implementer subagent** to rebase its own branch onto the **integration branch** tip and rerun the full test suite before reporting again.

6. When an integration merge advances the **frontier**, dispatch fresh **implementer subagents** for the newly unblocked slices. Parallel slices must have disjoint write scopes and stable shared contracts.

7. After all slices are integrated, call the Skill tool with "code-review" on the **integration branch**, against its starting commit as the fixed point and with this spec's contents as the spec source. Have the Spec subagent also execute every acceptance criterion on its named execution surface, reporting each as passed or failed with evidence. Give every finding a disposition: fix each finding you confirm as a defect; dismiss every other finding with the reason it does not apply. Apply fixes in a single fresh **fixer subagent** on the **integration branch**: test-first; re-executes every failed acceptance criterion on its named execution surface, and reruns the full test suite before reporting done.

8. Commit any remaining fix diff and report the **integration branch**.

9. Clean up all **implementer subagent** worktrees.
