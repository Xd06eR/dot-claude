# Motion

Motion is part of the interface's communication system. Use it to guide attention, communicate state, provide feedback, or preserve spatial continuity. If it does none of these, remove it.

## Purpose before technique

Before adding motion, complete one sentence: "This animation helps the user by..." Valid answers describe hierarchy, narrative sequence, feedback, orientation, or state transition.

Choose the smallest technique that serves that purpose:

- CSS transitions for simple interactive state changes.
- Keyframes for staged, one-shot sequences.
- View or shared-element transitions for continuity between states.
- Scroll-driven behavior when the scroll position genuinely carries the narrative.
- A capable animation system already in the project for complex physics or orchestration.

Do not add animation because a library or effect is available. Technical ambition never compensates for weak hierarchy, unclear content, or an unsettled direction.

## Ambition and restraint

Extraordinary motion is surface-specific:

- On operational UI, quality often feels like immediate response, spatial continuity, and an interface that never hesitates.
- On marketing or experiential surfaces, it can include sensory choreography and narrative.
- On performance-critical surfaces, the best motion may be nearly invisible.

Propose ambitious effects with their browser-support, performance, complexity, and fallback costs before building them. One extraordinary moment per surface is usually stronger than a series of competing effects. Keep celebration intensity proportional to the action's frequency and consequence: frequent, low-consequence actions need restraint, while rare meaningful completion or recovery can earn a more expressive moment.

Apply the removal test: if removing the effect changes nothing the user understands or feels, it was not carrying the experience.

## Timing and easing

Use a coherent timing vocabulary rather than unrelated values at each call site.

- Immediate feedback should feel effectively instant.
- Routine control and state transitions are usually brief.
- Larger entrances and spatial transitions can take longer when they preserve orientation.
- Deliberate storytelling can be slow only when the content earns it.

Easing should reflect the material and the state change. Entrances generally decelerate into place, exits leave with less ceremony, and movement between existing states should preserve continuity.

Spring-like motion can suit physical, playful, or direct-manipulation interactions. Use it where the product's material language supports it rather than as a universal default.

Keep ambient loops outside routine transition timing. They need their own semantic reason and a strict performance and accessibility budget.

## Interaction behavior

Prefer interruptible transitions for interactive states. When the user changes intent mid-motion, retarget from the current visual state instead of jumping or queueing an obsolete sequence.

Define both enter and exit behavior for conditional content. An element that enters carefully but disappears abruptly still feels unfinished. When one modal or dialog replaces another, let the outgoing surface finish exiting before the next enters unless a deliberate crossfade owns focus and interaction throughout; overlapping surfaces must not compete for focus.

Use:

- Small opacity and translation changes for entrances.
- Shorter, quieter exits.
- Restrained press feedback for tactile controls.
- Cross-fades or spatial transitions for icon and state swaps when they clarify change.

Do not animate every list item, card, or hover target by default. Sequence only when order carries meaning.

## Layout and rendering

Prefer animating `transform` and `opacity`. Animating dimensions, position, margins, and other layout properties can trigger expensive reflow and visual instability.

Avoid unnecessary layout-animation systems on large containers or deep subtrees. Measurement and reconciliation costs can produce jank and layout shift.

Use rendering hints sparingly and only for an observed issue. Permanent compositing hints consume memory and do not fix an inefficient animation design.

Use a small, explicit systemic layering scale for sticky navigation, modals, overlays, and decorative layers rather than arbitrary z-index values that obscure focus surfaces or content.

Reserve space for media, fonts, and asynchronous content so motion and loading do not cause layout shift. Keep heavy computation off the main thread, lazy-load substantial below-the-fold work, place decorative grain or noise overlays on non-scrolling layers that cannot receive pointer input, and avoid continuous filter effects on scrolling containers that trigger repaints.

## Scroll choreography

Use scroll-linked motion when scrolling is the natural narrative control. Common patterns include:

- Reveal on entry.
- Sticky or stacked scenes.
- Horizontal tracks driven by vertical scroll.
- Media sequences tied to scroll progress.
- Shared elements that transform as the narrative advances.

Pin and transform different wrappers when a pinned scene also scales or moves internally. Combining competing positioning systems on one element can cause snapping and coordinate drift.

Compute scroll distances from current content dimensions and recompute after resize. A stale distance can overshoot into blank space or leave part of the content unreachable. Horizontal tracks and their panels must preserve their intrinsic widths without shrinking so the measured scroll width equals the actual travel required.

Avoid unbatched scroll handlers and per-frame render-state updates. Use the platform or project's scheduled animation mechanisms and clean up observers, listeners, timelines, and animation frames on teardown.

Every scroll-driven sequence needs a non-animated path in which all content remains reachable.

## Reduced motion and capability

Reduced-motion preference overrides decorative intent.

Under reduced motion:

- Remove nonessential transforms, parallax, pinning, magnetic effects, and perpetual loops.
- Keep necessary state changes immediate or use a short opacity-only transition where that remains comfortable.
- Preserve content, navigation, and interaction parity.
- Avoid replacing motion with a different effect that creates the same discomfort.

Reduce nonessential motion on constrained devices and prefer responsiveness over visual smoothness. Degrade progressively through feature detection and fallbacks; the unenhanced experience must remain complete.

Motion must never disappear in a way that changes layout, loses content, or breaks orientation.

## Server and initial rendering

When a project renders on the server or hydrates client UI, the initial visual state must agree across renders. Do not initialize an element in a hidden or transformed client state that contradicts the server output.

Make initial state explicit and defer client-only enhancement until it can run without a visible mismatch or flash. Reading browser-only globals requires the project's appropriate runtime guard.

## Verification

Inspect motion in the browser rather than judging it from source or a static screenshot.

Check:

- The motion communicates its intended purpose.
- Enter, exit, interruption, and rapid repeated interaction behave correctly.
- Keyboard, touch, and pointer users receive equivalent state feedback.
- Reduced-motion mode preserves every task and content path.
- No unexpected layout shift, hydration warning, or content flash occurs.
- Animations stop and release resources on unmount or teardown.
- Resizing and orientation changes do not break scroll distances or pinning.
- Low-end and constrained-device behavior remains responsive.
- Measure the Core Web Vitals that the changed motion can affect with the project's available tooling against LCP ≤ 2.5s, INP ≤ 200ms, and CLS ≤ 0.1; a performance audit measures all three. Report any required metric that could not be measured instead of claiming a performance pass. A local timing change does not require unrelated page-load metrics.

When motion carries an important design promise or a claim concerns timing or interruption, capture the same URL, interaction, and region normally and with reduced motion. Use a continuous recording or frame strip. For sequences that animate, include the before, first animated, middle, last animated, and settled frames; an immediate reduced-motion change instead needs matched before and settled evidence, with no intermediate frames expected. Capture entrance and exit separately when both exist. Inspect available intermediate frames for occlusion, clipping, content swaps, interruption or reversal, and the final settled state. Keep each demonstrated sequence within one continuous run, never splice separate runs into one apparent interaction, and disclose any selected interval or playback-speed change.

Compare matching normal and reduced-motion states. Reduced motion must reduce or remove nonessential spatial movement where present and avoid unnecessary delay while preserving state feedback and meaning. Scale the capture to the claim: a simple state transition needs no recording when its behavior can be checked directly. Without the necessary temporal evidence, leave the related motion claim unverified.

For capture timing and validity when inspecting motion visually, follow [build.md](build.md).

## Debugging

When motion fails, inspect:

- Initial state and render mismatch.
- Conflicting animation systems controlling the same property.
- Missing teardown or duplicated observers.
- Layout-property animation and expensive measurement.
- Incorrect keys or identity for conditional elements.
- Scroll distances computed once instead of responsively.
- Reduced-motion logic that disables only part of an effect.

Fix the mechanism causing the defect rather than hiding it with a longer duration or additional visual effect.
