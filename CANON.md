# Harness Canon

The durable rulings of this harness with their why, and the live rulebook for its maintenance.

## 1. Authoring skills, commands, and agents

- **Frontmatter field order:** `name`, `description`, then `disable-model-invocation` and `argument-hint` when present, `tools` (agent allowlist; omit for all; the gating is load-bearing: a read-only agent carries read-only tools), `origin`.
- **Frontmatter origin:** `origin` is `custom` (hand-built here), the source repo's name, or `A + B` (multi-source merge).
- **Frontmatter quoting:** quote `description` with `""` only when it contains a colon. `argument-hint` marks required slots with `<>`, optional with `[]`; a complete-sentence question hint stays unbracketed; quote it only when YAML requires (a leading `[` or an inner colon).
- **Description = the routing surface:** one to three sentences carrying stance, trigger, and the mis-invocation guard, with returns as a phrase at most; never a workflow summary; path specs and behavioral detail live in the body. Descriptions open with an imperative or a noun phrase.
- **Skill references in bodies:** execute a model-invoked skill inline with `call the Skill tool with "X"` (a one-line gloss may follow the call, never replace it); execute a user-invoked skill declared in the caller's procedure with `read [name](../name/SKILL.md) and follow it`; mention a user-invoked skill as "the `X` skill", since a bare name is a dead reference. When either procedure's executor is a subagent, its action goes into the dispatch prompt as the subagent's own action.
- **Skills are self-contained:** a skill can ship without the owner's CLAUDE.md, so a rule the skill needs should be restated in the skill even when CLAUDE.md already carries it; that restatement is sanctioned, never a cache.

## 2. Permissions and protection layers

- **Security-plugin layer:** the security-guidance plugin has three layers; the write-time pattern warnings stay on as the only deterministic net, and the two LLM review layers stay off via the shared master switch ENABLE_CODE_SECURITY_REVIEW in settings env (the Stop-hook diff review hijacks the turn boundary on findings; commit-time review would fire on agent commits). The un-gated per-prompt baseline capture (subprocess latency, zero tokens) is the accepted residual cost of the pattern layer.
- **Permission precedence:** deny > ask > allow, first match regardless of specificity: a catch-all ask defeats every specific allow.
- **Compound commands:** evaluate per subcommand with ask/deny contagious across subshells.
- **Redirect targets:** checked against Edit/Write rules separately, so read-only allows cannot be hijacked into writes (/dev/null exempt).
- **Read and Edit deny reach:** Read/Edit deny rules extend to Bash file commands (cat/head/tail/tee), and a Read deny also blocks Write tool calls to the path.
- **Find and glob prompts:** find-with-action flags (-exec/-delete) are never auto-approvable by prefix rules, and write-flag commands with unquoted globs prompt.
- **Three-layer rtk permissions:** the rtk PreToolUse hook rewrites the command before permission evaluation, so rules match the rewritten string. Every allow entry is three layers: plain (rewrite-miss insurance), rtk middle (the engine's verified output target), proxy (the deliberate raw-output escape).
- **rtk rewrite map:** `rtk hook check <cmd>` dry-runs the engine: the authoritative per-command lookup for what the hook rewrites. npm run lint → rtk lint is a semantic swap (rtk's eslint wrapper, not the project script; the proxy form runs the real script).

## 3. Probing

- **Probe seeding:** fresh `claude -p` processes only; seed a task simulation with non-canonical vocabulary and judge from the behavior: self-reports confabulate. A prompt that names the behavior under test measures prompt-following, not the rule. Prompts in English (the drift condition is Chinese-reply pressure).
- **Probe containment:** a probe process runs unattended, so it is sandboxed by an allowlist of exactly what its task needs: `--tools` names the tools, the `--settings` overlay names the shell commands, and `--strict-mcp-config` limits MCP servers to those passed with `--mcp-config`. Installs run in a throwaway environment (a venv or project-local `node_modules`).
