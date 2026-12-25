#!/bin/bash
# PreToolUse(Bash) accident guardrail: block git push and destructive local
# git commands. Everything else (commit, gh pr/issue, gh infra mutations)
# falls through to the normal permission flow, which asks the user.
# Derived from Matt Pocock's block-dangerous-git.sh: https://github.com/mattpocock/skills/blob/main/skills/misc/git-guardrails-claude-code/scripts/block-dangerous-git.sh
# Also rejects 'git -C <path>' (global-flag position only): it breaks the
# allow-list prefix match and prompts the user; plain git runs allowed.
# Also blocks 'gh auth token': it prints the stored OAuth token.
# Greps the raw hook JSON directly: no jq/sed (an embedded quote would
# truncate a sed capture and hide a dangerous tail). Every payload field
# matches, not only the command text: a description mentioning a blocked
# pattern blocks too. Fail-closed by design.
# Patterns are word-anchored: near-misses like "gitcommittee" never block.
# The bare 'push -f|--force' net is deliberately wider than the git-anchored
# patterns: force-push stays blocked through flag-form evasions.
# Accident guardrail, not a security boundary.
# Residuals, accepted: quoting/flag-order bypasses (git "push", git -P push)
# and string-literal false positives (echo "git push", heredocs).
INPUT=$(cat)
GIT_GFLAGS='([[:space:]]+(-[cC][[:space:]]+\S+|--\S+=\S+))*'
DANGEROUS_PATTERNS=(
  '\bgit'"$GIT_GFLAGS"'[[:space:]]+push\b'
  '\bpush[[:space:]]+(-f\b|--force)'
  '\bgit'"$GIT_GFLAGS"'[[:space:]]+reset[[:space:]]+--hard\b'
  '\bgit'"$GIT_GFLAGS"'[[:space:]]+clean[[:space:]]+(--force|-[a-zA-Z]*f)'
  '\bgit'"$GIT_GFLAGS"'[[:space:]]+branch[[:space:]]+(-D\b|-d[[:space:]]+--force)'
  '\bgit'"$GIT_GFLAGS"'[[:space:]]+(checkout|restore)[[:space:]]+(--[[:space:]]+)?\.'
)
for p in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$INPUT" | grep -qE "$p"; then
    echo "BLOCKED: Remote or irreversible git commands are denied." >&2
    exit 2
  fi
done
if echo "$INPUT" | grep -qE '\bgh[[:space:]]+auth[[:space:]]+token\b'; then
  echo "BLOCKED: 'gh auth token' prints the stored OAuth token. Credential output is denied." >&2
  exit 2
fi
if echo "$INPUT" | grep -qE '\bgit([[:space:]]+(-c[[:space:]]+\S+|--\S+))*[[:space:]]+-C\b'; then
  echo "BLOCKED: 'git -C <path>' is denied. Run plain git from the working directory." >&2
  exit 2
fi
exit 0
