# Visual and interaction polish

Polish corrects the small optical and interaction defects that make an otherwise coherent interface feel assembled rather than designed. Apply these details during the build, not as a separate decorative layer at the end.

## Optical alignment

Geometric centering is not always optical centering. Play triangles, arrows, stars, asymmetric icons, and icon-only controls may need a small optical offset.

Fix the asset when it owns the bad bounds. Otherwise adjust margin, padding, or view-box alignment locally without disturbing the component's layout contract.

Check icon and text baselines together at the rendered size rather than trusting a flex center calculation alone.

## Nested geometry

Classify the parent/child relationship before changing a child radius:

| Arrangement | Rule |
|---|---|
| Concentric inset | For circular arcs sharing a center, `outer radius = inner radius + gap`. For nested superellipses, subtraction is nominal; inspect diagonal whitespace rather than assuming equal spacing |
| Flush fill or adjoining segments | The enclosure owns the exposed outer corners while internal joins stay square. Match hover fills and pseudo-elements to that contour without clipping popups or focus rings |
| Independent child card or group | Choose the child's own role and size treatment instead of mechanically subtracting all parent padding |

Keep radius, border, and component geometry consistent with the surface's shape system. A rounded control inside an otherwise sharp composition needs a deliberate reason.

## Borders, shadows, and elevation

Use borders for separation and focus. Use shadows when an element genuinely rises above another surface.

- Give depth an offset and an appropriate softness.
- Keep shadows subtle enough to work across the surfaces they cross.
- Avoid zero-offset colored halos as a substitute for depth.
- Choose border or shadow for one elevation signal; stacking both can create a ghost card.
- Avoid heavy default shadows on dense operational UI.

Inspect elevation in every promised theme affected by the change and over real content, not only over the default canvas.

## Images and media

A subtle neutral inset outline can keep image edges from blending into their surface, especially for photography with similar edge colors.

Use a neutral light or dark alpha appropriate to the theme. Do not tint every image outline with the brand accent.

Check image cropping, focal point, aspect ratio, and edge treatment at every breakpoint. An asset that technically loads can still be compositionally wrong.

## Browser surfaces

Theme the parts the browser draws:

- Text selection.
- Caret.
- Scrollbars where customization is appropriate.
- Focus rings.
- Underline offset and link treatment.
- Native form and validation surfaces used by the project.

These details should belong to the same visual system as the authored components. Do not override familiar native behavior in a way that harms usability.

## Text and numeric details

Use [typography.md](typography.md) for wrapping, measure, leading, light-on-dark compensation, and tabular numerals.

During polish, specifically inspect:

- Awkward short-line breaks and orphaned words.
- Heading space above versus below.
- Changing counters that shift surrounding layout.
- Paragraphs whose boundaries are marked twice.
- Text whose rendered weight or brightness differs from the intended hierarchy.

Judge the computed and rendered result, not the stylesheet's intention.

## Controls and hit areas

Meet the touch-target baseline in [accessibility.md](accessibility.md). Expand a small visual icon's target with layout or a pseudo-element when necessary, but never let expanded targets overlap.

Give interactive controls clear signifiers so they look clickable without requiring hover. Keep focus visible and distinct from hover.

Use restrained tactile feedback for press and selection. An exaggerated scale or bounce on every control makes routine interaction feel unstable.

## Menus, popovers, and tooltips

Every transient overlay should:

- Dismiss on outside interaction and Escape where appropriate.
- Restore focus to a logical place on close.
- Stay inside the viewport by flipping or repositioning only into space that fits.
- Escape clipping ancestors through the browser's top layer (such as the Popover API or a `<dialog>` opened with `showModal()`) without breaking layout or scroll behavior.
- Preserve keyboard and touch access.

Follow the touch tooltip rules in [accessibility.md](accessibility.md).

Truncated content must be available in full elsewhere. Never truncate errors or information required to complete the task.

## Toasts and transient state

Host a toast above the surface that reports it. If a panel owns its own toast and then unmounts, a delete or submit-and-close operation can lose its result announcement.

Report success and failure, not still-pending states as though they were outcomes.

For a failed transient operation, do not blank a row or surface to show an error; use an in-place notice for surface-tied failures and a transient notice for operation outcomes.

Use one loading treatment per page or component region. Concurrent regions should not flash unrelated spinner and skeleton styles without a system reason.

Reserve space or overlay error notices so their appearance does not shift the surrounding layout.

## Hover, touch, and responsive residue

Gate hover-specific enhancements behind actual hover capability rather than viewport width. A tap must not leave a stuck background, revealed action, or highlight intended only for hover.

On mixed-input devices, touch events must not trigger mouse-only hover behavior. Keep selected, expanded, enabled, pressed, and focus treatments independent of hover; clearing hover residue must not clear those states.

Check that:

- Essential actions do not depend on hover.
- Touch interaction does not leave hover residue.
- Truncation and responsive hiding do not remove essential information.
- Mobile layout changes do not alter the meaning or order of the task.

## Motion details

Use [motion.md](motion.md) for purpose, interaction behavior, reduced motion, timing, rendering, and cleanup.

Specify the properties that transition rather than using `transition: all`.

## Review output

Lead a polish review with the specificity verdict from the anti-convergence check in [anti-slop.md](anti-slop.md): could an unrelated product use this UI unchanged after a name and copy swap? If so, identify which subject-specific decisions are still missing.

For an interaction-heavy surface, walk the primary task as the people the interface actually serves, such as an impatient expert, a first-time user, and a keyboard or assistive-technology user. Report concrete failures for each rather than generic concerns.

Express each finding in a reproducible form:

```text
Location: <where>
Compared: <objects or visible endpoints>
Observed: <relationship versus intended relationship>
Correction: <responsible owner and change>
Retest: <condition that could invalidate the fix>
```

For example, a title closer to an action cluster than the actions are to one another visually joins that cluster; name the grouping correction and retest with a long title and hover state. Token compliance alone does not establish the intended relationship.

Report changes as before-and-after rows when that makes the improvement inspectable:

| Principle | Before | After |
|---|---|---|
| Nested geometry | Parent and child share one radius | Outer geometry accounts for the gap |
| Numeric stability | Counter width shifts surrounding content | Changing values use tabular numerals |
| Transition scope | Every property transitions | Only intended visual properties transition |

Include file paths and properties when they are not obvious. Omit checks that produced no change. Name any planned inspection that could not run and why.
