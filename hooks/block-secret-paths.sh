#!/bin/bash
# PreToolUse(Bash) guardrail: blocks Bash access to secret paths,
# backstopping the Read-deny rules that Bash grep/sed/interpreters
# could otherwise bypass.
# '.env' is delimiter-anchored (space, =, /, \, quote, <) so 'process.env'
# doesn't false-positive.
# Matching is case-insensitive (case-insensitive filesystems).
# One pattern covers .env / .env.* / .envrc by shared prefix.
# Greps raw JSON: no jq/sed (robust to embedded quotes). Every payload
# field matches, not only the command text: a description mentioning a
# secret path blocks too. Fail-closed by design.
# '[\\/]+' absorbs the JSON-doubled backslash in Windows paths.
# Residuals, accepted: shell glob/metachar forms (cat *.env,
# ~/.ss[h]/id_rsa) expand in the shell after the hook sees raw text.
# VCS output is not covered: the hook greps command text, not output, so
# an unscoped `git diff` or `git log -p` on a tracked secret-bearing file
# (settings.json) prints it. Scope VCS commands to paths.
INPUT=$(cat)
SECRET_PATTERNS=( '[ =/"'"'"'\\<]\.env' '\.ssh' '\.aws' '\.config[\\/]+gh' '\.credentials' )
for p in "${SECRET_PATTERNS[@]}"; do
  if echo "$INPUT" | grep -qiE "$p"; then
    echo "BLOCKED: Access to credential files is denied." >&2
    exit 2
  fi
done
exit 0
