---
paths:
  - "**/*.py"
  - "**/*.pyi"
  - "**/pyproject.toml"
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.js"
  - "**/*.jsx"
  - "**/*.mjs"
  - "**/*.cjs"
  - "**/*.mts"
  - "**/*.cts"
  - "**/*.html"
  - "**/*.css"
  - "**/*.scss"
  - "**/*.sass"
  - "**/*.less"
  - "**/*.vue"
  - "**/*.svelte"
  - "**/*.astro"
  - "**/*.sh"
  - "**/*.bash"
  - "**/*.zsh"
  - "**/*.ps1"
  - "**/*.bat"
  - "**/*.cmd"
  - "**/*.sql"
  - "**/*.graphql"
  - "**/*.gql"
  - "**/*.proto"
  - "**/*.go"
  - "**/*.rs"
  - "**/*.java"
  - "**/*.kt"
  - "**/*.rb"
  - "**/*.php"
  - "**/*.c"
  - "**/*.h"
  - "**/*.cpp"
  - "**/*.hpp"
  - "**/*.cs"
  - "**/*.swift"
  - "**/Dockerfile*"
  - "**/Makefile"
  - "**/*.mk"
  - "**/*.yml"
  - "**/*.yaml"
  - "**/requirements*.txt"
  - "**/tsconfig*.json"
  - "**/*.mdx"
---

# Comment Rules

**Default to no comments.** Keep only:

- Legal or license headers.
- Documentation comments for a published public API contract, not internal or merely exported code.
- Non-obvious behavior forced by an external dependency, platform, vendor, or protocol we cannot change, with an issue or RFC link when available.
- Narrowly scoped tool directives with their justification, and toolchain-mandated safety documentation; file-wide disables never qualify.

A would-be comment that fails the keep list is a design signal, not text to keep. Carry it in the code instead:

- **Encode it:** when a type, runtime check, test, or lint rule can carry the stated constraint, encode it there and delete the comment.
- **Reshape it at the root cause:** rename, extract, strengthen types, delete the dead path, drop the parameter, or use the real API; never bolt on a symptom guard. A surprise in our own code is a defect to fix at the exact symbol, not a topic to explain.

Delete process narration, change narration, section banners, commented-out code, and justifications for workarounds whose cause we can change.

Judge by evidence, not by the comment's own claims:

- A tool directive survives only when the check it silences is faulty, pedantic, or style-only. Look up the rule: if it catches real bugs or protects correctness or safety, the directive is a defect, so delete it and fix the code it was hiding.
- A comment that claims importance (`IMPORTANT`, `do not remove`, `too risky`, `fine for now`) is a claim, not evidence: prove it against the live code today, or delete it.
- Never shorten a comment that fails the keep list into a smaller alibi; delete it.
- When unsure, delete.
