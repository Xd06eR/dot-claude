# Prototype

A prototype is throwaway code that answers one question. It is not an early production implementation.

## State the question

Write one sentence naming the uncertainty, the smallest experiment that would settle it, and what evidence would settle it. Useful questions include:

- Does this interaction feel understandable and reversible?
- Does this state model handle a difficult sequence of events?
- Can this data shape represent the required case?
- Does this UI work inside the real page's density and navigation?
- Which interaction model best supports the task?

If the question is only "which visual direction should we choose," follow [variants.md](variants.md) instead. If the question concerns implementation feasibility or correctness rather than design, use the appropriate engineering workflow instead of forcing a visual prototype.

Keep the question visible in the artifact or its handoff so a returning viewer can understand what the experiment tests.

## Choose the smallest experiment

### UI prototype

Use a UI prototype when someone needs to experience an interaction, layout behavior, flow, or state transition.

Default to a plausible existing application host for UI experiments, because real data, navigation, density, and surrounding components expose problems that isolated mockups hide.

Use one of these shapes:

- **Hosted experiment:** render the experimental subtree inside an existing page while preserving its real data and application context.
- **Temporary route:** use a clearly marked route only when application integration is the question being tested and no existing host can contain the experiment.
- **Standalone artifact:** use one self-contained HTML file under `.scratch/design-ui/` only when integration is not part of the question and either no plausible application host exists or a self-contained artifact best exposes the question. Logic prototypes use this shape by default as described below.

A UI prototype can offer several alternatives when the question concerns interaction structure. Show the full relevant state after every action or alternative switch. A URL-controlled switcher is useful for comparison: expose the current key and name, provide previous and next controls that wrap around, keep the URL shareable and reload-stable, support left and right arrow keys without intercepting editable controls, and exclude the switcher from production. The purpose remains answering the stated question rather than selecting a visual system.

Never perform production mutations or writes. Hosted experiments may use production data read-only when the real application context is necessary; otherwise use read-only snapshots, stubs, or clearly marked scratch stores. Mutation experiments must use stubs or clearly marked scratch stores.

### Logic prototype

Use a logic prototype when a state model, reducer, data shape, or business rule needs to be pushed through cases that are difficult to reason about on paper.

Isolate the logic in a small, portable module with no DOM or UI dependencies. Choose the shape that fits the question:

- A pure reducer for discrete actions over one state value.
- An explicit state machine when legal transitions are central.
- Pure functions over a plain data type for transformations.
- A small module with a clear method surface when ongoing internal state is essential.

Build a single self-contained HTML shell around that module. It should open without a build step or server and be understandable to a non-developer.

Include:

1. The question and a short explanation in domain language.
2. The full relevant current state in a readable panel, updated after every action with the latest change called out.
3. Free-play controls for every action, allowing exploration in any order.
4. Guided scenarios for the happy path, difficult edge cases, and illegal transitions.

Each guided scenario starts from a known initial state and explains what to watch for. Provide a tab or equivalent selector for each scenario, an explicit reset action, and ordered executable step buttons. Each step performs its action and advances the walkthrough so a non-developer can reproduce the exact sequence. Controls use domain language rather than implementation names.

Keep the shell restrained. Its job is to expose state and transitions, not to demonstrate visual effects.

## Prototype constraints

- Make the artifact easy to run and obviously marked as a prototype.
- Keep state in memory unless persistence is the question being tested. Use a clearly marked scratch store when persistence is essential.
- Add only the error handling needed to run the experiment.
- Do not add a production test suite, speculative abstraction, or generalization for future needs.
- Keep calls flowing one way from the shell into the module's public interface.
- Do not ship prototype controls, switchers, routes, or scaffolding in production.
- Keep the work scoped to the one question.

A prototype that needs extensive production hardening before it can answer the question is too large. Reduce the experiment.

## Hand over the experiment

Open the artifact when the environment permits or give the user its exact path and run method. Explain the controls, the scenarios, and the state to watch. For a UI prototype, inspect the render using [build.md](build.md).

Record each guided scenario's known initial state, ordered actions, expected observable checkpoints, and actual results. When browser automation is available, follow [Drive interaction scenarios](build.md#drive-interaction-scenarios) to execute them. Record what remains untested. Screenshots can demonstrate layout, but they cannot prove a gesture, transition, or interaction. Name the environment and evidence behind behavioral claims.

## Capture the verdict

When the question is answered, report:

- **Question:** the uncertainty the experiment addressed.
- **Verdict:** what the evidence supports.
- **Evidence:** the scenarios and observations behind the verdict.
- **Decision:** what should change in the real design or implementation.
- **Artifact:** the path to the prototype and any supporting captures.
- **Not covered:** cases the experiment did not settle.

Preserve a validated logic module as the source for a proper implementation. Rewrite UI and interaction code to production standards rather than promoting the prototype shell unchanged.

After capturing the verdict, or when the user explicitly stops before a verdict, stop session-created servers, browser sessions, and debug profiles and clear their temporary state without deleting the named evidence. On an early stop, report the question as unanswered and identify what remained untested. For hosted experiments, preserve unrelated and user-authored changes and remove switchers, rejected alternatives, temporary wrappers, styles, and routes from production source. Restore the original production state when no decision is adopted. Cleanup does not authorize a branch or commit.

Disposable artifacts remain under `.scratch/design-ui/` by default. If the user wants a durable primary source, ask for its destination. Branch creation and commits each require explicit user authorization; otherwise retain the named artifacts and verdict under `.scratch/design-ui/` and report their paths.

## Anti-patterns

- Building several color or copy variations and calling them an interaction experiment.
- Sharing so much layout code between alternatives that none can challenge the structure.
- Testing a state model through a page that hides the current state.
- Adding a framework or server when a standalone file would answer the question.
- Generalizing the experiment beyond its stated question.
- Treating a successful demonstration as proof of uncovered cases.
