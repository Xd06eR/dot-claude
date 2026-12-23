# DESIGN.md

`DESIGN.md` is the project's maintained visual-design authority, not a session log or a copy of this library.

## Decide the documentation action

Check whether `DESIGN.md` or an equivalent maintained visual-system file exists.

When one exists, ask whether to update it, start fresh, or leave it unchanged unless the request already makes that choice explicit.

- **Update:** carry existing decisions forward as constraints and change only the approved parts.
- **Start fresh:** replace the visual direction while preserving product truth, content, function, and explicit brand commitments.
- **Leave unchanged:** follow the existing file for the current artifact without modifying it.

When no file exists but the codebase already has a coherent visual identity, offer to document that identity rather than inventing a replacement. If the identity is incomplete, preserve confirmed assets and recognizable traits while filling the gaps with the user.

## Record settled decisions

Write only decisions the user approved or explicitly delegated. Every recorded value should have a consumer: implementation, review, QA, or a future design decision.

Do not record:

- Discarded variants or experiment logs.
- Provisional ideas that were not approved.
- Every possible token or component.
- Values invented only to make the document look complete.
- Generic rules copied from this library without project-specific meaning.
- A defective implementation as though it were an approved system rule.

When documenting an existing identity, distinguish a deliberate decision from a defect to fix. Do not canonize an inconsistent implementation detail or an unchallenged anti-default pattern from [anti-slop.md](anti-slop.md) merely because it is present.

## Template

Adapt the sections to the project and omit unused roles. Do not leave placeholder text in the finished file.

```markdown
# Design System: [Project Name]

## Product Context

- **What this is:** [1-2 sentences]
- **Who it is for:** [target users]
- **Space or industry:** [category and relevant peers]
- **Project type:** [web app, dashboard, marketing site, editorial, internal tool]
- **Surface jobs:** [Persuade, Operate, Read, or Experience by surface]

## Aesthetic Direction

- **Direction:** [name or concise description]
- **Memorable thing:** [the single idea or signature]
- **Decoration:** [how much and why]
- **Mood:** [how the product should feel]
- **Reference material:** [real sources used, when relevant]

## Typography

- **Display:** [face, usage, and rationale]
- **Headings:** [face and treatment]
- **Body:** [face, measure, and rationale]
- **UI and labels:** [face and treatment]
- **Data:** [face and numeral behavior]
- **Code:** [face]
- **Scale:** [the values in actual use]
- **Loading:** [the project's existing strategy]

## Color

- **Approach:** [restrained, committed, balanced, expressive, or project-specific]
- **Canvas and surfaces:** [roles and values]
- **Text:** [primary, secondary, muted]
- **Action and focus:** [roles and values]
- **Borders and states:** [roles and values]
- **Semantic colors:** [success, warning, error, information]
- **Theme behavior:** [light, dark, system, or fixed]

## Spacing and Shape

- **Base and scale:** [values in use]
- **Density:** [compact, comfortable, spacious, with context]
- **Radius:** [scale and nesting rule]
- **Elevation:** [border and shadow doctrine]

## Layout

- **Approach:** [grid, editorial, asymmetric, hybrid]
- **Content widths:** [values and contexts]
- **Responsive behavior:** [how composition changes by surface]
- **Signature composition:** [the recognizable structural move]

## Motion

- **Purpose and approach:** [minimal-functional, intentional, expressive, or project-specific]
- **Timing and easing:** [the system's actual vocabulary]
- **Reduced motion:** [how tasks and content remain equivalent]
- **Signature moment:** [the one authored behavior and what it communicates]

## Do and Do Not

- Do: [specific, checkable rules]
- Do not: [category defaults and project-specific failure modes to avoid]
```

## Authoring craft

Lead with the design description and pin the exact value where one exists, such as "Gently curved edges (8px radius)."

Say where and why a token or rule is used, not only what it is. Use decisive language for firm decisions and distinguish them from provisional ones.

Use a small named rule only when it captures a doctrine worth citing later. Do not turn every preference into a slogan.

Document each value once and let consumers reference it. Do not define competing values in multiple sections.

A preview, implementation, or review that contradicts the file is a finding to resolve with the user, not permission to rewrite the file silently. Classify the discrepancy before editing:

- **Approved-direction conflict:** the implementation violates a currently approved visual decision. Correct the implementation or obtain an explicit new direction from the user.
- **Observed-value drift:** the implementation contains a candidate durable value that the file does not record. Present the discrepancy and record the observed value only after the user approves it as a durable decision.
- **Verification-harness drift:** a capture recipe, selector, fixture, or test environment no longer reaches the intended surface. Repair the harness and rerun it without rewriting product or design truth.

A code change alone does not prove that `DESIGN.md` is stale. A file hash or schema match establishes artifact identity or shape, never visual truth.

## Confirmation and handoff

Once the direction is settled and before implementation, summarize the decisions that will be recorded and identify any values supplied by the agent rather than explicitly chosen by the user.

After approval, write or update the file and report:

- The documentation action taken.
- The durable decisions recorded.
- Any assumptions left for the user.
- The implementation or verification work that should follow.

After the documentation report, follow the implementation routing in [Present the direction](direction.md#present-the-direction); non-spec-driven work continues through [build.md](build.md). The document and the implementation must not become independent authorities.
