# Accessibility

Accessibility is a hard quality gate for interactive UI. Native semantics first: the correct element is usually better than ARIA, and incorrect ARIA can be worse than no ARIA.

Use established, well-tested focus-trap or headless-component behavior already present in the project for complex widgets such as dialogs, comboboxes, listboxes, and tabs. When no established behavior exists, follow the corresponding WAI-ARIA APG pattern exactly rather than improvising keyboard or focus behavior; this does not require a new package. Hand-rolled implementations often miss keyboard and focus edge cases.

## Semantics and names

- Use semantic headings, landmarks, buttons, links, lists, tables, and form elements for their actual purpose.
- Keep heading levels logical without skipped levels.
- Give every control an accessible name that describes its action.
- Give icon-only buttons an explicit accessible name.
- Do not attach click behavior to a generic `div` or `span` without the required role, keyboard behavior, and focus support.
- Do not place an `aria-label` on an element whose semantics cannot use it.
- Do not hide a focusable element from assistive technology.
- Use ARIA only when native semantics do not express the required behavior.

## Images and media

- Decorative images use empty alternative text and are hidden from assistive technology where appropriate.
- Meaningful images have concise alternatives that communicate their purpose in context.
- Complex visualizations need an equivalent textual explanation or data view.
- Captions, transcripts, and audio descriptions are provided when the media content requires them.
- Image alternatives do not repeat adjacent captions or include decorative photo-credit text.

## Forms

- Every input, select, and textarea has a programmatically connected label.
- Personal-data inputs set appropriate autocomplete tokens.
- Required fields expose their required state programmatically; visual markers are hidden from assistive technology when redundant.
- Helper and error text is associated with the relevant control.
- Errors identify the problem and recovery, and urgent submission errors are announced appropriately.
- Placeholders provide examples, never the only label.
- Input, placeholder, label, helper, error, and focus treatments meet contrast requirements against their actual surfaces.
- Text inputs remain at least 16px on focus where mobile browsers would otherwise force zoom and destabilize layout.
- Authentication steps allow paste, autofill, and password managers instead of requiring transcription, memorization, or puzzles (WCAG 2.2 SC 3.3.8).

## Dynamic content and notifications

- Dynamic updates use an appropriate live region, with polite announcement by default and assertive announcement only for urgent information.
- Toasts and transient results remain available long enough to perceive and do not steal focus unexpectedly.
- Loading, empty, and error states are exposed as meaningful state changes rather than visual-only replacements.
- A failed operation keeps the affected content and entered data available.

## Keyboard and focus

- Every interactive element is reachable and operable by keyboard.
- Tab order follows the logical task and reading order; positive tabindex values are not used to patch broken structure.
- Focus is always visible and is not hidden behind sticky or overlapping surfaces.
- Focus moves intentionally when a dialog, menu, or view opens and returns to a logical trigger when it closes.
- Resize and reflow preserve input drafts and keyboard focus. A control that remains visible and interactive is not remounted merely to change layout; if the focused control is removed, move focus to a suitable surviving control without opening a mobile keyboard unnecessarily.
- An active modal contains focus and makes the background inert, including blocking background scroll, and Escape closes it where appropriate.
- Menus, popovers, tabs, carousels, and custom widgets implement their expected arrow-key and activation behavior.
- No interaction requires a precise pointer path or hover alone.

## Contrast and visual presentation

- Meet the WCAG 2.2 AA contrast minimums (SC 1.4.3): normal text at least 4.5:1 and qualifying large text at least 3:1.
- Essential icons, control boundaries, focus indicators, and other non-text information meet the WCAG 2.2 SC 1.4.11 non-text contrast minimum of 3:1 against adjacent colors.
- Ghost buttons and controls over imagery remain readable across the entire image, using a suitable surface, scrim, or outline.
- State and meaning are not communicated by color alone.
- Text remains usable under zoom, reflow, increased spacing, and both promised themes.
- Secondary text on colored surfaces is tinted from that surface's hue or set as the foreground at reduced opacity, never neutral gray, and meets the contrast thresholds above.
- Controls, focus indicators, and state meaning remain identifiable in forced-colors mode.

## Touch, drag, and gestures

- Apply Fitts's Law: touch targets are large enough and separated enough to avoid accidental activation, with 44px as the practical baseline where feasible, never below the WCAG 2.2 SC 2.5.8 floor of 24 CSS px or equivalent spacing.
- Drag and slider controls work under touch: a drag completes, an off-axis swipe scrolls the page, and an on-axis drag moves the control.
- Interrupted gestures recover correctly after pointer cancellation, lost capture, release outside the control, or window blur.
- Every drag interaction has a usable non-drag alternative when dragging is not essential.
- On touch devices, suppress auxiliary-only tooltips and give explanatory content a direct or tap-accessible path rather than hover.

## Motion and cognitive load

- Respect reduced-motion preferences using the rules in [motion.md](motion.md).
- Avoid unexpected context changes, automatic focus jumps, and perpetual motion that interferes with reading or operation.
- Provide enough time and control for moving, auto-updating, or time-limited content.
- Keep navigation, labels, and interaction patterns consistent across the product.

## Evidence and verification

Use a real browser and keyboard to exercise the primary task. Inspect accessibility tree or equivalent semantics where tooling permits.

Verify using the viewports and input paths relevant to the affected accessibility properties and the current procedure's inspection scope. For Build, follow [Preview and refinement](build.md#preview-and-refinement). Include every promised theme when visual presentation is affected and reduced motion when motion or timing is affected. Test zoom and text resizing when text, layout, or known user needs make them relevant.

Screenshots and resized viewports can verify layout but cannot prove gesture or keyboard behavior. For behavioral evidence, name what produced it: emulated viewport, synthesized touch or pointer input, physical device, browser engine, and any assistive technology used.

Report what stayed untested. Chromium evidence does not establish Safari behavior, and a semantic inspection does not establish a complete screen-reader experience.
