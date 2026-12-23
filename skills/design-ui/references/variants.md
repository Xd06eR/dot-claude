# Design variants

Variants compare contrasting visual directions before commitment. The result is a selected direction, not production code.

## Establish the brief

Read the relevant product content, existing UI, and `DESIGN.md` when present. Using the grilling procedure in [direction.md](direction.md), settle:

- The audience and the surface's job.
- The content and user flow.
- Realistic content ranges and important states.
- The fixed identity that every direction must preserve.
- What may vary and the criteria for choosing a winner.
- What would make a polished result feel wrong for this product.

Record an **identity lock** using observed values: dominant surfaces and accents, type pairing, layout topology, surface treatment, imagery, and voice. A missing design file is not permission to invent a new identity; read the existing interface.

Variation inside an established identity is the default. A deliberate identity departure requires an explicit current request for redesign or a substantially different direction.

## Generate contrasting concepts

Three directions are a useful default. Adjust the count to the decision, stopping before additional options become repetitive.

Name each concept with a concrete direction and its primary axis of difference:

- Hierarchy and emphasis.
- Layout topology.
- Typographic system within the available identity.
- Color strategy using approved palette roles.
- Density and information grouping.
- Structural decomposition or progressive disclosure.
- Aesthetic world when an identity departure is approved.

Variants must represent real choices. Different shades of one idea, small spacing tweaks, or the same composition with swapped copy do not constitute exploration.

Before rendering, compare the concepts:

- Give each a distinct, concrete family or idea.
- Read their one-line descriptions together and rework any that rhyme.
- Apply the headline-swap test: if the same headline can move between concepts without changing the design's meaning, they are too similar.
- When color is the primary axis, ensure the directions use genuinely different color strategies rather than minor shifts of one hue.

Do not simplify one concept into a tidier copy of another and present it as an additional choice.

Present the named concepts before rendering and invite immediate redirection. Proceed with generation unless the user changes the directions or count.

## Choose the comparison surface

Use the surface that gives the most realistic judgment with the least throwaway infrastructure.

### Existing application

When the direction belongs in an existing page, mount alternatives in that page's real context when practical. Preserve real navigation, data, density, and surrounding structure so the alternatives are judged against reality rather than in isolation.

Use a URL-controlled switch such as `?variant=` and a visually separate switcher when this helps comparison. Keep the switcher keyboard-operable, shareable, reload-stable, and impossible to ship as part of production UI.

A temporary route is appropriate only when application integration is itself part of the comparison and no existing host can contain it. When integration is not being tested, follow the Standalone comparison below.

### Standalone comparison

For a new or unhosted surface, create self-contained variants and one comparison page under `.scratch/design-ui/` in the working project. Each variant should open directly and use realistic content without requiring a production integration.

The comparison page should identify every direction, embed the variants side by side, and let the user inspect each at full size. Report every generated variant and every failure with its reason rather than silently omitting one. Open the comparison page when possible, or provide its exact path or URL, before asking for feedback.

## Quality bar

Every direction must be complete enough to judge:

- Clear hierarchy and one understandable primary path.
- Real content at representative density.
- Readable type, contrast, and responsive behavior.
- Controls that look interactive without depending on hover.
- The surface's job legible from the render.
- Important states or edge cases that could change the direction decision.
- The fixed identity preserved unless departure was approved.

Do not polish one early favorite while the other directions remain underdeveloped. Each option needs enough fidelity for a fair comparison. Inspect every rendered option with the available browser automation at representative widths; when render inspection is unavailable, state that gap explicitly.

## Collect and apply feedback

Ask the user:

- Which direction is closest?
- What should remain from it?
- What should change?
- Is anything worth transferring from another direction?

Read the feedback back before editing:

```text
PREFERRED: <direction>
KEEP: <elements and principles>
CHANGE: <requested changes>
DIRECTION: <one-line synthesis>
```

Regenerate or edit the selected direction and any other variants the user wants reworked, rebuild the comparison surface, and reopen it or provide the updated path or URL before collecting the next feedback round. If none of the directions works, use the feedback to derive a new concept round rather than making cosmetic changes to a rejected set.

## Lock the direction

Restate the selected direction in concrete terms:

- The thesis and the category default it refuses.
- Palette, typography, density, and component language.
- What the user should understand, believe, or do.
- The first viewport's composition and primary action.
- The signature interaction or material.
- The path to the selected artifact.

If any line is only a mood, keep exploring without terminal cleanup.

After the selected direction is specific enough to implement, or the user explicitly stops, clean up the comparison:

- Preserve unrelated and user-authored changes.
- Remove comparison scaffolding from production source, including switchers, rejected alternatives, temporary wrappers, styles, parameters, and routes.
- Restore the original production state when exploration stops without a selection.
- Stop session-created servers, browser sessions, and debug profiles and clear their temporary state; retain the named captures, reports, and `.scratch/design-ui/` artifacts.

The selected result remains a direction, not promoted comparison code. Implement it through the route below rather than carrying the comparison shell into production. Cleanup does not authorize a branch or commit.

A variant round is complete when the user selects a direction or explicitly stops exploration. Close the round by reporting the selected direction or explicit stop, the artifact paths, the checks run, and any unresolved decisions. An explicit stop without a selection ends after cleanup and the report. With a selected direction, follow [Present the direction](direction.md#present-the-direction) for implementation routing. When no spec-driven stop applies, continue through [build.md](build.md), or record the approved system decisions through [design-doc.md](design-doc.md) when documentation was requested.
