# Claude Code Agent Harness

This repository is the `~/.claude` directory itself.

## Workflow

```mermaid
flowchart TD
    grill_with_docs["grill-with-docs"] -.-> grill_me["grill-me"]
    grill_with_docs -.-> open_questions["open-questions"]
    design_ui["design-ui"] -.-> open_questions
    open_questions -->|design settles| to_spec["to-spec"]
    grill_me -->|design settles| to_spec
    to_spec -->|spec approved| implement_spec["implement-spec"]
    implement_spec -.-> code_review["code-review"]
    code_review -->|confirmed defect| implement_spec
    code_review -->|review passes| open_questions
```

Dashed arrows are one skill calling another. Solid arrows follow a spec from design to close.

Optional pre-grilling: run the `sharpen` skill to deepen a task brief or the `reframe` skill to find the expert words before entering the flow.

## Skill sources

Every skill carries its primary source in frontmatter `origin` (`custom` for the hand-built ones). Adopted from:

- [deepseek-harness](https://github.com/deepseek-ai/deepseek-harness)
- [mattpocock](https://github.com/mattpocock/skills)
- [pstack](https://github.com/cursor/plugins/tree/main/pstack)
- [reverse-skill](https://github.com/zhaoxuya520/reverse-skill)

## Hooks

| Hook | Purpose |
|------|---------|
| `rtk hook claude` | Token-optimized Bash proxy |
| `hooks/block-agent-without-protocol.sh` | Blocks dispatches by subagents and those with no prior agent-dispatch skill invocation |
| `hooks/block-git-gh-mutations.sh` | Blocks remote or irreversible `git` commands, `git -C`, and `gh auth token` |
| `hooks/block-secret-paths.sh` | Blocks Bash access to secret paths |

## Restore MCP servers

User-scope MCP registrations live in `~/.claude.json`, which is per-machine and outside this repository. One command after a fresh clone:

```bash
claude mcp add --scope user --transport http context7 https://mcp.context7.com/mcp
```

Verify with `claude mcp list` (expect `Connected`).

## Credentials

To protect a credential file from the agent, block both routes: add a `Read(...)` rule to `permissions.deny`, and add a pattern to `SECRET_PATTERNS` in `hooks/block-secret-paths.sh`. Verify each block with an empty dummy file of the same name: a Read and a Bash `grep` on it should both be denied.
