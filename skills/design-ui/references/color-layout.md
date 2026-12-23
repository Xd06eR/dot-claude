# Color and layout

Color and layout establish the page's hierarchy before copy is read. Derive both from the direction, the content, and the surface's job.

## Color roles

Build a role-based system rather than a bag of swatches:

- Canvas and elevated surfaces.
- Primary, secondary, and muted text.
- Primary action, focus, selection, and current state.
- Borders, dividers, and disabled treatments.
- Success, warning, error, and information states.
- Data and visualization categories when the product needs them.

Give each color a job and a usage boundary. An accent gains force through rarity, so spend it on action, selection, and state rather than general decoration.

Use one coherent neutral family. Tint neutrals when the brand hue genuinely improves cohesion; neutral gray is valid. Avoid drifting between unrelated warm and cool neutrals within one system.

## Palette construction

Derive ramps systematically, preferably in a perceptual color space such as OKLCH:

- Vary lightness deliberately across surface and text roles.
- Reduce chroma near the lightest and darkest ends when saturation would muddy the ramp.
- Check actual contrast in context rather than trusting token names.
- Prefer explicit role colors over long chains of translucent overlays whose contrast depends on what sits underneath.
- Challenge pure black, pure white, and oversaturated accents as automatic choices. Off-black, off-white, and calibrated chroma often preserve depth and blend with the neutral system; an explicit brief, brand, or approved direction can still earn the stronger values.

A restrained palette is often right for Operate surfaces, while a committed hue can own a Persuade or Experience surface. Both are directions, not defaults. Purple, cream, terracotta, neon on black, and other model-favorite palettes require the same product-specific justification as any other choice.

Do not invent separate accent colors for individual sections without a system reason. Semantic state colors remain meaningful even when the brand accent changes.

## Dark mode and theme consistency

Compose dark mode from the same brand and token system. Do not mechanically invert the light palette.

- Preserve role hierarchy, action prominence, and brand recognition.
- Recheck contrast, shadow, border, image, and focus treatments.
- Keep one theme logic across a page unless an explicit narrative device calls for a deliberate transition.
- For a new consumer-facing surface, settle theme behavior during grilling. Default to system-driven light and dark modes unless the user or use scene explicitly chooses a fixed theme.
- Support the theme behavior the product promises, whether fixed, system-driven, or manually switchable.

Test every promised theme with real content. A second theme is the same system under different lighting, not an independent design.

## Spacing and grouping

Use a spacing scale that supplies the steps the interface actually needs. A 4px base often provides useful intermediate steps; an existing project scale remains authoritative.

Create rhythm through contrast between tight and generous intervals:

- Group by meaning with proximity before adding containers.
- Give related elements less space than unrelated groups.
- Let priority and content density determine section separation.
- Preserve recognition through repetition, breaking the rhythm only when content or priority changes.

Equal spacing everywhere gives every element equal weight. Variation without a grouping rule is noise.

Pace the scroll with deliberate changes in density, scale, and quiet within one grammar. A dense passage earns a quieter one, and the page ends with a real close rather than trailing off after the last component.

## Layout and composition

Choose layout from content structure, sequence, and priority. Establish:

- The primary reading or task path.
- The element that commands the first glance.
- The grouping and order of supporting material.
- The composition at each meaningful viewport.
- The behavior when content reaches realistic minimum and maximum sizes.

Use grid, flexbox, intrinsic sizing, and container-aware behavior as appropriate. Avoid fragile percentage arithmetic and layouts that depend on one exact copy length.

A page can be grid-disciplined, editorial, asymmetric, or hybrid. Consistency does not require repeating the same section composition, and variety does not require a different trick for every section. Change the composition when the content's job changes.

Challenge the default split header with a large headline on the left and a small floating explainer on the right. Stack the headline and explanation unless the second column carries substantive aligned content, a real visual, or an interactive element.

## The first viewport

The first viewport should state or demonstrate the product's thesis, not merely introduce a generic topic.

- Show the product's most characteristic idea, mechanism, work, or action.
- Make the primary action visible and understandable when the surface has one.
- Use real content and assets rather than a stock hero formula.
- Plan headline, media, navigation, and action together so nothing important is pushed below the fold by accident.

A large number with small supporting labels, a gradient accent, and a generic call to action is one possible composition, not a default answer.

Apply the memory test: if someone leaves after one viewport, what can they describe an hour later? If the honest answer is only a mood, the concept has not committed to a product-specific thesis.

## Operate surfaces

Operate surfaces apply Jakob's Law: optimize for earned familiarity so a category-fluent user understands the interface immediately and trusts its states. A gray screen with one accent color is the category default without the category's polish, not restraint; hierarchy, state, density, and component behavior still need deliberate design.

- Prefer familiar navigation and control patterns.
- Keep component vocabulary consistent across screens.
- Use one well-tuned type system rather than marketing-style display treatments.
- Spend accent color on action, selection, and meaningful state.
- Use loading placeholders that preserve the final layout and empty states that teach the next action.
- Allow density when it helps scanning and comparison; data tables do not follow prose-measure rules.

Innovation belongs where it improves the task. Reinvented scrollbars, unfamiliar modals, decorative motion, and novel navigation need concrete user value.

## Read surfaces

Let the visual world own the frame, such as the masthead, navigation rail, ground, and section openers, while the reading column remains calm.

- Use a readable body face, real contrast, and an appropriate measure.
- Keep code, tables, notes, and navigation structurally distinct.
- Preserve a familiar reading order and wayfinding.
- Do not let expressive typography or layout interrupt sustained comprehension.

## Persuade and Experience surfaces

The world may structure the page, but every part still works as a page. Navigation reads as navigation, copy remains readable, and the primary action remains plainly actionable.

For Persuade, the primary action is the one the visitor came to take, in its working form. A decorative link pointing elsewhere does not replace it.

For Experience, let the work lead from the first viewport. Exploration can be expressive without hiding orientation or basic controls.

## Radius, borders, and depth

Apply the nested geometry, border, shadow, and elevation rules in [polish.md](polish.md).

## Responsive and interaction guardrails

- Rethink composition for each context rather than scaling pixels uniformly.
- Make every multi-column layout's narrow-screen behavior explicit.
- Do not rely on hover to expose essential information or actions.
- Meet the touch-target sizing and separation rules in [accessibility.md](accessibility.md).
- Use dynamic viewport units where mobile browser chrome would otherwise cause jumps.
- Preserve content, actions, and state visibility at every breakpoint. When space narrows, reallocate space or wrap complete semantic groups before truncating content, collapsing controls to icons, or moving actions into overflow menus; primary actions and primary states must not disappear.

Inspect real renders and computed values. A layout that merely avoids horizontal overflow can still fail hierarchy, reachability, or task completion.
