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
  - "**/*.mdx"
  - "**/tsconfig*.json"
---

# Web Rules

## JavaScript and TypeScript

- **No compiler-silencing type escapes:** do not use `as any`, `as unknown as T`, non-null `!`, or added `any` to bypass a type error; narrow with a type guard, use `unknown`, or fix the type at the boundary. Do not use `@ts-ignore` or `@ts-nocheck`; use `@ts-expect-error` only in tests that assert expected type failures. Never loosen `strict` or its constituent flags to make `tsc` pass. If the type system cannot express a verified invariant, surface the tradeoff.
- **Validate external data:** do not cast `JSON.parse` output or other external input; parse it with the project's schema parser, or narrow with a type guard when none exists.
- **Exhaustive variants:** close switches over discriminated unions with a `never` exhaustiveness check so adding a variant fails to compile.

## Async

- **Handle promise rejection:** await, return, pass each promise to a combinator, terminate the chain with a non-throwing `.catch()` that reports or converts the failure without returning a rejected promise, or deliberately fire and forget with the reason stated inline. Empty rejection handlers and `void` used only to silence a linter are defects.

## UI frameworks

- **No Effect-based synchronization in React:** do not use `useEffect`, `useLayoutEffect`, `useInsertionEffect`, or local wrappers around them; reach for derived state during render, event handlers for user interactions, or a server-state library instead. If synchronization with an external system appears to require an Effect, surface the conflict rather than moving the side effect into `useMemo`, a ref, an event handler, or another hook.
