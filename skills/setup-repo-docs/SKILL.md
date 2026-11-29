---
name: setup-repo-docs
description: "Create a project's repo docs: CLAUDE.md (agent-facing rules), an AGENTS.md symlink to it, and a product-facing README.md."
disable-model-invocation: true
origin: custom
---

Create the repo's three docs: `CLAUDE.md` (agent-facing rules), an `AGENTS.md` symlink to it, and a product-facing `README.md`. Content is mined from the project's real history — decisions, traps, commands — never invented to fill a template; sections appear only when they carry content, and the docs grow by hand from there.

## Process

1. **Detect.** Find the repo root (`git rev-parse --show-toplevel`; fall back to the working directory if not a git repo). Note what already exists: `CLAUDE.md`, `AGENTS.md`, `README.md`. If the user named a context folder — notes from an earlier session — read it now.
2. **Mine.** Collect seed material from three sources: the live conversation, the repo itself (manifest scripts, config, layout — commands come from the repo, never from memory), and any named context folder. Mine for the stack, verify/build/test commands, decisions already made (each with its why), and traps hit (verified behavior that cost time). Apply the admission gate at the source: a line earns its place only when work would go wrong without it, or the same problem has bitten twice.
3. **Fill gaps.** Ask only what mining could not settle — an ambiguous command, a what/why the conversation never stated. No standard questionnaire; each project's gaps differ.
4. **Present.** Show exactly what will be written: the full `CLAUDE.md` and `README.md` content and the symlink.
5. **Write.** `CLAUDE.md` from the template below — only sections with content, in template order; an existing `CLAUDE.md` updates in place: extend sections, never overwrite user content, never duplicate the header. `AGENTS.md` as a real symlink to `CLAUDE.md`. `README.md` from the template; an existing one updates in place.
6. **Stop.** Report what was written. Do not start any further setup.

## The CLAUDE.md template

```markdown
# <Project>

AGENTS.md is a symlink to this file; edit here, never there. A line earns its place only when work would go wrong without it, or when the same problem has bitten twice.

## Commands

<verify / build / test commands, taken from the repo's own scripts>

## Decisions

<each entry: the decision, then the why>

## Traps

<each entry: the trap, then the verified behavior>
```

## The README.md template

```markdown
# <Project>

<One paragraph: what it is and why it exists.>

## Quick start

<install and run, from the repo's real setup — included only when the stack is settled>
```
