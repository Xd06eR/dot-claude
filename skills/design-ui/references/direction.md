# Visual direction

Derive the visual direction from the product rather than from a catalog of fashionable looks.

## Authority and evidence

Resolve direction inputs in this order:

1. The user's explicit current decision.
2. Approved `DESIGN.md` decisions, brand assets, and product constraints.
3. Existing components, tokens, content, and conventions in the repository.
4. The principles in this library.

A one-off departure does not rewrite the design system. Surface a conflict between the request and an approved direction instead of silently resolving it.

Even without a design file, read the identity already present in the product: colors, type, spacing, layout topology, imagery, copy register, and recognizable interactions. Preserve confirmed assets unless the user approves a different direction.

## Derive the direction

Establish:

- **Product:** what it does, what makes it distinct, and what a generic template could not claim.
- **Audience:** who uses it, their context, expertise, and expectations.
- **Surface job:** what someone must understand, believe, or accomplish.
- **Content:** the real material, its density, and its important states.
- **Memorable thing:** the single idea, feeling, claim, or visual that should remain after the first encounter.
- **Constraints:** accessibility, brand, technical, regulatory, and existing-product commitments.
- **Success evidence:** what a successful result must demonstrate.

Ask for the memorable thing when the brief does not provide it. Embody it in one signature element and keep the surrounding system disciplined enough for that signature to carry. Decoration that competes with it is noise.

State the direction as a **one-line Design Read**: the surface and audience, the intended visual language, the important constraints, and the signature element. A useful read lets another designer picture the intended result without defaulting to a generic style.

## Grill the design

Interview the user until the decisions that change the artifact are settled. Ask two or three questions per round, chosen for how much their answers alter the direction, comparison, or experiment, and give a recommended answer with each. Find facts in the repository or with available tools instead of asking the user for them; assert the likely reading and invite correction rather than asking what evidence already answers.

For a build-bound feature, call the Skill tool with "open-questions" when the first design question or ruling arises. It maintains `OPEN-QUESTIONS.md` as the interview proceeds; the `to-spec` skill owns the **Iterate to approval** step; this interview continues to own the visual decisions.

The interview is done when every decision in the Establish list above is settled by the user or written as a stated assumption the user approved. Do not turn unresolved product or preference choices into silent assumptions. Proceed on stated assumptions only when the user asks to continue without more discussion.

Recommendations come from the product's world, never from category fashion: never offer canned aesthetic lanes ("clean and minimal", "modern SaaS") as options.

## Explore the subject's world

Derive candidates from what the audience knows: its graphic traditions, tools, places, rituals, artifacts, language, and materials. Consider what the product would be as a physical object and what its world looked like before the web.

First name the category's rut: the page it always ships, the predictable opposite, and the brief's most literal visual reading. Keep those defaults out of the candidate set except when the literal reading is genuinely the strongest candidate and can be justified beyond familiarity.

For each candidate, record:

- Why it resonates with this audience.
- Its ground, palette, type voices, layout behavior, and signature element.
- What it deliberately refuses from the category default.

Near-duplicates count as one candidate. If every candidate uses the same material or metaphor, the exploration has stopped at the subject's most obvious artifact. Widen the derivation before choosing.

The brief's literal metaphor is one candidate, not an automatic answer. On Operate and Read surfaces, do not derive candidate worlds from the tools the audience operates: a terminal, control panel, or instrument handed to a working or reading surface becomes a costume. On Persuade and Experience surfaces, those tools usually belong to the category rut unless a product-specific reason earns them. A world never licenses hateful, militarist, or otherwise harmful symbols as decoration.

## Surface classification

Classify each surface by its job, not by the product as a whole. A tool's landing page can be Persuade while its documentation is Read.

| Surface | Primary job | Direction latitude |
|---|---|---|
| **Persuade** | Help a visitor understand, believe, and act | The world may structure the page, but the category's primary action stays obvious and usable |
| **Operate** | Help a user complete a task | Favor earned familiarity; the world supplies type, palette, density, and one signature element rather than unfamiliar controls |
| **Read** | Help a reader understand content | The world owns the frame while the reading column stays calm, legible, and predictably navigable |
| **Experience** | Let work, place, or exploration lead | The work leads from the first viewport; navigation supports exploration without becoming a puzzle |

Hybrid products classify per section.

## Build one coherent system

A direction is a system of reinforcing choices, not a collection of independently attractive decisions.

- **Typography:** roles and contrast express the surface's job.
- **Color:** roles and rarity establish hierarchy, action, and state.
- **Layout:** composition gives the content a recognizable rhythm.
- **Spacing:** proximity and separation reveal grouping and priority.
- **Motion:** transitions explain change and preserve continuity.
- **Copy and assets:** the product's own language and material carry its identity.

Name the safe choices that meet category expectations and the deliberate risks that give the product its own face. Every risk needs a reason, a benefit, and a cost. Coherence is the baseline; distinctiveness comes from chosen risks, not from adding more decoration.

When the user changes one part, check the whole system. Flag a real tension and offer a coherent adjustment, then accept the user's final choice.

If the user admires part of a rejected direction, transfer its discipline rather than its costume. For example, borrow a palette's commitment or a grid's density courage, not a recognizable motif that belongs to another world.

## Research when it changes the decision

Research the category only when the user asks for it. When category research would materially improve the decision, offer it and wait for the user's agreement. If search or browser evidence is unavailable after research is approved, state that the direction relies on built-in design knowledge instead.

- Identify shared table stakes, current conventions, and opportunities to differentiate.
- Inspect real products when browser or search tools are available; record actual fonts, palettes, density, layouts, and interactions rather than guessing.
- Look beyond direct competitors to the subject's own world for distinctive material.
- Challenge a category convention only with a product-specific reason.

Summarize what the research changes. Research that only produces a mood board is not enough to settle a direction.

## Redesign and extension

Determine whether the work is an extension, a preservation redesign, or an approved visual overhaul.

Before changing an existing product, record:

- Brand tokens and recognizable traits.
- Information architecture, primary navigation, key user paths, anchor IDs, and deep links.
- Content, copy voice, and interactions that already work.
- Accessibility wins that must not regress.
- SEO baseline: ranking pages, meta titles, structured data, and OG cards.
- URL, analytics, form, consent, and integration commitments, including button, form-field, and section identifiers used by downstream tracking or autofill.
- The actual visual, interaction, and performance debt, with evidence from the render, including broken layouts, dead links, generic stock imagery, and performance traps to retire.

For preservation work, improve typography, spacing, color calibration, motion, and composition before replacing whole structures. Keep URLs, anchor IDs, navigation labels, tracking-dependent identifiers, form semantics, copy voice, brand marks, and legal copy stable unless the user explicitly approves a change.

For an overhaul, preserve product truth, content, function, and explicit brand commitments. The old interface is evidence about the product, not authority over its next visual direction.

## Present the direction

Apply Hick's Law: present one coherent recommendation rather than an unranked menu. Include:

- The Design Read and memorable thing.
- The visual system and why its parts reinforce each other.
- The signature element.
- The safe choices and deliberate risks.
- The important tradeoffs and unresolved user decisions.

When an independent opinion would materially improve the decision and the user authorizes a subagent, offer one fresh-context design direction. Keep your own draft out of its prompt so the second direction is not anchored. Agreement is not a vote: present meaningful divergences as alternatives for the user, and report whether the independent pass completed, was unavailable, or was declined.

Invite adjustment on named decisions. A direction is settled when the user can approve what will be built and what will deliberately remain outside the direction.

After the `to-spec` skill completes **Iterate to approval** for this work, complete any requested `DESIGN.md` step, then stop instead of continuing into Build. Wait for the user to invoke the `implement-spec` skill with the spec name.
