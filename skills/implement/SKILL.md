---
name: implement
description: Implement a piece of work based on a spec or task.
disable-model-invocation: true
origin: mattpocock
---

Implement the work described by the user in the spec or task.

Before you change behaviour, call the Skill tool with "tdd".

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

Then call the Skill tool with "code-review" to review all commits made in this session. Commit any fixes on top.
