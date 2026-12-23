# Typography

Typography carries hierarchy, voice, density, and readability. Choose faces and typesetting from the surface's job and the product's world, not from a default pairing.

## Roles

Define only the roles the product uses:

- **Display:** the signature voice for heroes, major statements, or editorial moments.
- **Heading:** structural hierarchy across sections and components.
- **Body:** sustained reading and explanatory copy.
- **UI:** labels, controls, navigation, and short operational text.
- **Data:** tables, metrics, timestamps, counters, and other changing values.
- **Code:** source, commands, identifiers, and technical values.

One well-tuned family can cover several roles, especially on Operate surfaces. A display and body pairing is a choice, not a requirement. Use a separate monospace for code, data, or measurement only when that role exists; monospace as a generic technical costume adds no information.

## Face selection

Choose a face for its actual character, language coverage, weights, numeral features, rendering quality, and fit with the direction. Verify that the selected face exists and can be loaded through the project's existing font mechanism.

Avoid reaching for the current AI-default display voices without a product-specific reason. Inter, Space Grotesk, Fraunces, Instrument Serif, Geist, and similar fashionable defaults are not inherently wrong, but choosing them automatically produces category-interchangeable work. An explicit brief, existing brand, or approved design system wins.

Do not use serif as a shorthand for creativity, luxury, editorial quality, or warmth. Use it when its character supports the subject and surface. Do not inject a serif word into a sans headline, or the reverse, merely to manufacture emphasis; weight, slant, scale, or color within the same family usually gives stronger coherence.

Avoid novelty faces with poor readability or limited practical weights. Display character belongs in display roles, not in dense UI labels or sustained body copy.

Useful role candidates when they fit the direction include:

- Display: Satoshi, General Sans, Instrument Serif, Clash Grotesk, Cabinet Grotesk.
- Body and UI: Instrument Sans, DM Sans, Source Sans 3, Geist, Plus Jakarta Sans, Outfit.
- Data and code: JetBrains Mono, IBM Plex Mono, Geist Mono, or the project's existing mono face.

These are options, not a rotation or a prescription. Repeating one choice across unrelated products needs a reason.

## Scale and hierarchy

Build a deliberate scale with a clear ratio between levels. Use weight, color, spacing, and measure alongside size; raw scale alone makes headings shout without improving hierarchy.

- Keep one logical heading hierarchy and avoid skipped levels.
- Use a tighter, fixed scale for operational UI rather than fluid marketing-style headings.
- Let the real copy determine the largest viable display size at every breakpoint.
- Check italic descenders and diacritics for clipping; tight line heights need enough reserve for the actual glyphs.
- Keep emphasis within a consistent vocabulary rather than introducing a new face for one word.

A heading that wraps badly is a typesetting failure even when its nominal scale follows the design tokens.

## Measure and leading

Set measure by content and task:

- Sustained prose usually works best around **65-75ch**.
- Short UI copy, captions, and compact operational text can be narrower.
- Dense data layouts and tables are governed by their columns and scanning patterns, not by a prose-measure cap.

Tune line height with the face, measure, and content. Longer lines generally need more leading; compact UI can be tighter without becoming cramped. Light text on a dark surface may need slightly more leading, tracking, or weight to compensate for perceived brightness and bleed.

## Wrapping and rhythm

- Use balanced wrapping for headings and short titles.
- Use pretty wrapping for short-to-medium body text, captions, descriptions, and list items where supported.
- Leave long prose, code, and preformatted content to natural wrapping rules.
- Give a heading more space above than below so it separates from the previous block and binds to its own content.
- Mark paragraph boundaries with spacing or a first-line indent, not both.
- Prevent orphaned controls, labels, and short fragments where the composition makes them distracting.

Judge computed layout and real copy, not stylesheet intent.

## Numerals and data

Use tabular numerals for counters, timers, prices, tables, and values whose changing width would otherwise make the layout shift. Use proportional numerals when they better serve editorial prose.

Check decimal alignment, units, signs, truncation, and locale formatting with realistic minimum, typical, and maximum values, following the truncation rules in [polish.md](polish.md).

## Font loading and fallbacks

Use the project's existing font-loading mechanism and load only the faces and weights the system uses. Provide metric-compatible fallbacks and avoid invisible text while fonts load.

A fallback is a resilience measure, not a license to substitute a different design voice silently. If the intended face cannot be loaded, report the gap and choose an available face deliberately rather than accepting the closest system default.

## Verification

Inspect real content at the task's selected viewports rather than imposing a fixed matrix. For Build, use the inspection scope in [Preview and refinement](build.md#preview-and-refinement). Check:

- Face identity and intended roles in the actual render.
- Hierarchy and heading order.
- Wrapping, overflow, clipping, and italic descenders.
- Measure, leading, and paragraph rhythm.
- Tabular alignment and changing-number stability.
- Contrast in every promised theme and affected state.

Count distinct families and roles across the render. Additional faces need a defined job; unexplained proliferation is a system-consistency defect.
