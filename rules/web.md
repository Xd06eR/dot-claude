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

### Type escapes

- **No compiler-silencing type escapes:** do not use `as any`, `as unknown as T`, non-null `!`, or added `any` to bypass a type error; narrow with a type guard, use `unknown`, or fix the type at the boundary. Do not use `@ts-ignore` or `@ts-nocheck`; use `@ts-expect-error` only in tests that assert expected type failures. Never loosen `strict` or its constituent flags to make `tsc` pass. If the type system cannot express a verified invariant, surface the tradeoff.
- **`satisfies` over `as` when checking a value against a type:** it validates without widening literal types.

### Boundaries and validation

- **Validate external data:** do not cast `JSON.parse` output or other external input; parse it with the project's schema parser, or narrow with a type guard when none exists; annotate the schema or validator with the type it proves so the two cannot drift. Validate once at the boundary and trust types inside.
- **Type guards must verify their claim:** a guard that asserts what it does not check hides the bug behind a name that says it is safe; make the guard's body prove the predicate.
- **Narrow in order of strength:** discriminant switch, then the `in` operator, then `typeof` or `instanceof`, then a user-defined type guard; cast only after validation.
- **Derive types from existing schemas:** when a schema or generated type already defines a shape, derive with `Pick`, `Omit`, `Parameters`, `ReturnType`, `Awaited`, or `typeof` instead of declaring a duplicate interface.

### Modeling

- **Model variant state as discriminated unions:** use a shared literal discriminant field per variant, with one discriminant name (`kind`, `type`, or `tag`) used consistently, never an optional-field bag, so contradictory states cannot be represented.
- **Construct types so illegal values cannot exist:** strengthen a loose type, such as non-empty tuples or start plus duration for a range, where it forces a non-null assertion, a cast, or a "should never happen" throw; keep the simplest type whose operations stay total everywhere else.
- **Brand primitives that could be confused:** validate once at the boundary and brand the value so roles cannot mix; a brand comes from a verifying type guard, never from a cast.
- **Exhaustive variants:** close switches over discriminated unions with a `never` exhaustiveness check so adding a variant fails to compile.

### Calls and output

- **Pass object arguments over positional parameters:** argument order is self-documenting and same-type swaps stay visible at the call site; skip on hot paths where the allocation matters.
- **No `console.log` in shipped code:** report through the project's structured logger with enough context to debug from an id.

## Async

- **Handle promise rejection:** await, return, pass each promise to a combinator, terminate the chain with a non-throwing `.catch()` that reports or converts the failure without returning a rejected promise, or deliberately fire and forget with the reason stated inline. Empty rejection handlers and `void` used only to silence a linter are defects.

## UI frameworks

- **No Effect-based synchronization in React:** do not use `useEffect`, `useLayoutEffect`, `useInsertionEffect`, or local wrappers around them; reach for derived state during render, event handlers for user interactions, or a server-state library instead. If synchronization with an external system appears to require an Effect, surface the conflict rather than moving the side effect into `useMemo`, a ref, an event handler, or another hook.
