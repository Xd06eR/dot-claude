---
name: implement-spec
description: Implement an approved spec with exploration, implementer, and merger subagents.
disable-model-invocation: true
argument-hint: <spec>
origin: mattpocock
---

Implement the named approved spec and all its requirements. Read the spec and its source entries in `OPEN-QUESTIONS.md`; a missing spec stops the build.

The goal is the entire spec implemented on a single **integration branch**.

Ground the **task graph** in the implicated code and tests. When exploring the codebase, read `GLOSSARY.md` (if it exists) so questions, interfaces, and test names use the project's domain language, and respect ADRs in the area you're touching. For visual or UI work, read `DESIGN.md` when present and change it only with explicit user approval.

Derive an internal **task graph** of independently verifiable vertical slices with blocking relationships. The **frontier** is every slice whose blockers are complete.

Delegate all hands-on work, including debugging, to subagents, each started with a fresh context window.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, source entries, research notes, and previous commits. Don't duplicate information already available via pointers. Give exploration, implementer, and merger subagents pointers to the relevant `GLOSSARY.md`, ADR, and `DESIGN.md` sections.

**Implementer subagents** should be run in the background where possible for maximum concurrency.

## Steps

1. Present the task graph and a proposed dispatch plan.

2. (optional) Use an **exploration subagent** for relevant codebase files or external documentation. Write any notes in the project's `.scratch/` directory and give future subagents its absolute path. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create an **integration branch** and check it out in a separate, clean worktree. Record its starting commit for the code review.

4. Use a fresh **implementer subagent** for each slice, each in its own worktree on its own branch. Each implementer subagent:
   - confirms its worktree is based on the **integration branch** before starting, and resets onto it if not;
   - calls the Skill tool with "tdd" to build the slice;
   - calls the Skill tool with "diagnosing-bugs" for a hard bug that resists the red-green loop;
   - merges the **integration branch** tip into its own branch before reporting done

5. Once an **implementer subagent** completes, merge its work to the **integration branch** with a **merger subagent**. The merger runs integration checks after merging.

6. When an integration merge advances the **frontier**, dispatch fresh **implementer subagents** for the newly unblocked slices. Parallel slices must have disjoint write scopes and stable shared contracts.

7. After all slices are integrated, verify every acceptance criterion on its named execution surface, then call the Skill tool with "code-review" on the **integration branch** against its starting point. Give every finding a disposition: fix confirmed defects; rule a judgement call inapplicable only with its reason. Apply fixes in a single fresh **implementer subagent** in the integration worktree on the **integration branch**. Rerun the affected checks and call the Skill tool with "code-review" again on the fix diff. Repeat this fix-and-review cycle until no confirmed defect remains unfixed.

8. Commit any remaining fix diff and report the **integration branch**.

9. Clean up the implementer and integration worktrees.
