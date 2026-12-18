# Build

Build starts once the direction is settled enough to implement. The artifact is the real UI, not a separate design document.

## Establish the starting point

Identify the available direction source:

- **Visual reference:** an approved mockup or screenshot. Inspect it directly and treat its visible decisions as the target.
- **Plan:** a written specification or a direction settled with the user in this session. Extract the intended visual and interaction decisions from it.
- **Existing system:** `DESIGN.md`, brand assets, tokens, components, or an established interface. Carry those decisions forward.
- **Open brief:** use the grilling procedure in [direction.md](direction.md) to settle the decisions that would otherwise become guesses.

Read `DESIGN.md` when present. Its approved tokens and rules override values inferred from a mockup or from model habit. If the user explicitly requests a departure, keep the departure scoped to the requested artifact and surface any durable-system implication.

## Write the implementation spec

Before writing markup, state a compact spec that another reviewer can check:

- Color roles with their actual values or existing token names, plus theme behavior.
- Font roles with their actual faces and weights or existing token names, plus scale, measure, and loading behavior already available in the project.
- Spacing, radius, border, and elevation treatments with concrete values or token names.
- Components and content blocks, including each section's claim, proof, or task.
- Layout and responsive transformations.
- Interaction states and motion.
- Real assets and content sources.
- The output location and the intended verification method.

Complete the real copy before writing markup. Every required section needs its actual content at realistic density, not a placeholder representing copy to be written later.

Prefer existing tokens and components. Do not duplicate a working component or invent ad-hoc values when the system already provides the decision.

## Fit the project

Match the repository's framework, language, styling approach, file layout, and component idioms. Read neighboring components when their conventions are relevant.

Use capabilities already present in the project rather than prescribing or adding packages, frameworks, icon libraries, font services, or animation libraries. If the requested result genuinely needs a capability the project lacks, surface that as a separate decision rather than silently installing it.

Write production files in their proper repository location. Keep the change scoped to the requested surface and preserve unrelated work.

## Build to the direction

- Express design tokens through the project's existing token mechanism rather than scattering unexplained literals.
- Use semantic structure and a logical heading hierarchy.
- Build responsive behavior intentionally for each meaningful viewport.
- Provide the interaction states the surface needs, including loading, empty, error, hover, active, disabled, and focus where applicable.
- Preserve meaningful accessibility and reduced-motion behavior.
- Keep controls, notifications, errors, and empty states in one consistent copy register.

Fidelity to the direction matters more than implementation elegance. A simple value that reproduces the approved composition is better than a clever abstraction that changes it. When consistency conflicts with task clarity, choose clarity and keep the necessary departure as small as possible.

Commit every visible atom to the direction. Navigation, buttons, inputs, menus, notifications, scrollbars, focus rings, selection, and other browser surfaces should not look like unconsidered defaults inside an otherwise committed design.

When the direction names a material or technique, implement the real effect rather than a static imitation. Do not substitute gradients, glass, icon tiles, or decorative masks for an authored asset the concept needs.

## Content and assets

Use content from the visual reference, plan, repository, or approved brief. Read [anti-slop.md](anti-slop.md) for content, proof, and asset requirements.

## Preview and refinement

A Build preview is the real UI or its render. Give the user a way to inspect it through the project's existing preview or development path, or through a standalone artifact under `.scratch/design-ui/` in the working project when no host application exists. For standalone HTML previews, optionally make headline and copy blocks `contenteditable` so the user can adjust wording live; preserve those tweaks during subsequent surgical edits.

Use the available browser automation to inspect representative mobile, tablet, and desktop renders. Read the captures rather than inferring the result from source. When render inspection is unavailable, state that gap explicitly.

Before comparing the render with the direction, inventory its salient elements in your own words so the review is not anchored to whatever the plan omitted.

Run at most two self-check rounds, batching fixes between them. Then present the result and ask the user what should change. Continue the user feedback loop until the user explicitly calls it done. After about ten feedback rounds without that confirmation, ask once whether to continue iterating or stop at the current state rather than looping indefinitely.

During refinement:

1. Apply feedback with surgical edits that preserve unrelated and user-authored changes.
2. Reinspect the affected view after editing.
3. Score each requested fix as resolved, partial, or unresolved using fresh evidence.

Do not regenerate an entire file for a local change. Do not open an unrelated redesign during a refinement pass.

## Render floor

Verify the following where they apply:

### Composition

- The render is faithful to the settled direction, with coherent visual hierarchy and real content.
- The first three elements that attract the eye match the intended hierarchy.
- Every required content block and action is present and findable.
- Spacing separates groups and binds headings to their content.
- Layout remains intentional at each viewport and with realistic content extremes.
- Navigation, controls, and primary actions remain visible and usable.

### Type and material

- The rendered faces load through the project's font mechanism and match the intended character, not only the declared font names ([typography.md](typography.md)).
- Text wraps without clipping, overflow, broken hierarchy, or unreadable measure.
- Flat CSS or clean vector does not stand in for textured, dimensional, or photographic material required by the direction.
- The page ground's value and temperature match the direction rather than drifting toward a habitual cream or blue-black rendition.

### Color and depth

- Body and essential text meet WCAG 2.2 AA contrast; large text and non-text controls use the thresholds in [accessibility.md](accessibility.md).
- Secondary text on colored surfaces meets the contrast and hue-tinting rule in [accessibility.md](accessibility.md).
- Count distinct non-gray colors and their roles across the render. Additional colors need a defined job; unexplained proliferation is a system-consistency defect.
- Shadows carry meaningful elevation, and borders are not stacked with shadows without purpose.
- Focus, selection, caret, scrollbar, and other browser surfaces belong to the same system.

### States and behavior

- Keyboard access, visible focus, and accessible names meet [accessibility.md](accessibility.md).
- Hover, focus, active, disabled, loading, empty, and error states are present where needed.
- Controls name their action, and errors explain the problem and recovery.
- Motion communicates something, respects reduced motion, interrupts and cleans up cleanly, and does not destabilize layout ([motion.md](motion.md)).
- Images, icons, and other assets load successfully and remain valid in every promised theme ([anti-slop.md](anti-slop.md)).

## Capture validity

Settle entrance motion before capturing so animation timing does not hide content. For general review, capture the full page from the document top. State-specific and component captures can provide additional evidence. Inspect each capture once to confirm it shows the claimed state.

A malformed capture is not evidence. Recapture before judging or fixing the UI.

Verify fixes against a fresh render, never against a description of the fix. A build with unresolved material findings is not complete.

## Implementation boundaries

- Keep design reasoning and strategy text out of shipped markup and browser-delivered output.
- Do not add speculative features, components, tokens, or abstractions beyond the request.
- Do not change the broader design system as a side effect of a local build.

## Completion

Report the implemented direction, the files produced, the checks run, and any unresolved decisions. When documentation was enabled, include the report from [design-doc.md](design-doc.md).
