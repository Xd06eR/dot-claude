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
  - "**/package.json"
  - "**/requirements*.txt"
  - "**/tsconfig*.json"
  - "**/*.mdx"
---

# Comment Rules

**Default to no comments.** Keep only:

- Legal or license headers.
- Documentation comments for a published public API contract, not internal or merely exported code.
- Non-obvious behavior forced by an external dependency, platform, vendor, or protocol we cannot change, with an issue or RFC link when available.
- Narrowly scoped tool directives with their justification, and toolchain-mandated safety documentation; `@ts-ignore`, `@ts-nocheck`, and file-wide check disables never qualify.

For anything else, change the code: rename, extract, strengthen types, or redesign surprising behavior. When a type, runtime check, test, or lint rule can carry a stated constraint, encode it there and delete the comment. Delete process narration, change narration, commented-out code, and justifications for workarounds whose cause we can change. When unsure, delete.
