---
name: implement
description: Implement a piece of work based on a spec or task.
disable-model-invocation: true
origin: mattpocock
---

Implement the work described by the user in the spec or task. Write the starting commit to the project's `.scratch/` for the code review.

Before you change behaviour, call the Skill tool with "tdd".

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

Then call the Skill tool with "code-review" to review the commits since the starting commit. Commit any fixes on top.
