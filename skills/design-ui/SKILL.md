---
name: design-ui
description: Design and improve visual UI through grilling, with Build, Variants, and Prototype (throwaway UI or logic prototypes), and optional DESIGN.md maintenance.
disable-model-invocation: true
origin: custom
---

Design and improve visual UI by grilling first, using the capabilities and conventions already present in the project. This file routes the work; the design concepts, procedures, and verification rules live in `references/`.

Every run reads at least [references/direction.md](references/direction.md) and one procedure reference below, then loads other references only as the work reaches them.

## Procedures

Select one procedure from the request and read its reference in full. Build is the default.

| Request | Procedure | Read |
|---|---|---|
| Design and build a UI from a brief, mockup, or approved direction | **Build** | [references/build.md](references/build.md) |
| Compare contrasting visual directions before committing | **Variants** | [references/variants.md](references/variants.md) |
| Answer a UI, interaction, or logic question with a throwaway experiment | **Prototype** | [references/prototype.md](references/prototype.md) |

## References

| Need | Read |
|---|---|
| Visual direction, grilling, surface jobs, and redesign constraints | [references/direction.md](references/direction.md) |
| AI-default patterns, content, proof, and asset guidance | [references/anti-slop.md](references/anti-slop.md) |
| Typography, type roles, measure, and wrapping | [references/typography.md](references/typography.md) |
| Color, spacing, layout, and surface composition | [references/color-layout.md](references/color-layout.md) |
| Visual and interaction polish | [references/polish.md](references/polish.md) |
| Motion principles and verification | [references/motion.md](references/motion.md) |
| Accessibility requirements | [references/accessibility.md](references/accessibility.md) |
| Pattern names and visual vocabulary | [references/pattern-vocabulary.md](references/pattern-vocabulary.md) |
| Optional `DESIGN.md` structure and authoring contract | [references/design-doc.md](references/design-doc.md) |

## Entry gates

- Read the request, any supplied mockup, the relevant existing UI, and `DESIGN.md` when present before choosing a direction.
- Read [references/design-doc.md](references/design-doc.md) only when the user asks to create, revise, or maintain `DESIGN.md`.
- Write production UI in its repository location and disposable previews, comparison pages, screenshots, and standalone experiments under `.scratch/design-ui/` in the working project. Use a clearly marked temporary route only when an experiment must run inside the real application.
