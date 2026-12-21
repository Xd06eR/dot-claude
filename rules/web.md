---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.js"
  - "**/*.jsx"
  - "**/*.mjs"
  - "**/*.cjs"
  - "**/*.mts"
  - "**/*.cts"
  - "**/*.vue"
  - "**/*.svelte"
  - "**/*.astro"
  - "**/*.html"
  - "**/*.mdx"
  - "**/tsconfig*.json"
---

# Web Rules

## JavaScript and TypeScript

- **No compiler-silencing type escapes:** do not use `as any`, `as unknown as T`, non-null `!`, or added `any` to bypass a type error; narrow with a type guard, use `unknown`, or fix the type at the boundary. Do not use `@ts-ignore` or `@ts-nocheck`; use `@ts-expect-error` only in tests that assert expected type failures. Never loosen `strict` or its constituent flags to make `tsc` pass. If the type system cannot express a verified invariant, surface the tradeoff.
- **Validate external data:** do not cast `JSON.parse` output or other external input; narrow it with a type guard or the project's existing schema parser.

## Async

- **Handle promise rejection:** await, return, or pass each promise to a combinator, or terminate the chain with a non-throwing `.catch()` that reports or converts the failure without returning a rejected promise. Empty rejection handlers and `void` used only to silence a linter are defects.

## UI frameworks

- **No Effect-based synchronization in React:** do not use `useEffect`, `useLayoutEffect`, `useInsertionEffect`, or local wrappers around them; reach for derived state during render, event handlers, or a server-state library instead. If synchronization with an external system appears to require an Effect, surface the conflict rather than moving the side effect into `useMemo`, a ref, an event handler, or another hook.
