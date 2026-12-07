# inventory

the verdict on every skill, mcp, and tool in the design practice. suppliers
are catalogs: their numbers and styles are examples, and `rules.md` wins
every conflict. a skill not listed here is outside the design practice and
carries no design law.

this is the one index of the practice. any other design router defers to
it, and a newcomer gets its verdict here through `doctrine/tool-intake.md`.

verdicts:

- **house**: part of the practice itself.
- **supplier**: a catalog to draw from.
- **watch**: a supplier that states numbers (durations, breakpoints) in an
  imperative voice. read its values as examples, never as rules.
- **opt-in**: a full visual system or external service, used only when
  the operator asks for it.

## skills

### house

- `studio`: this skill. the rules, playbook, practices, inventory, and doctrine.
- `studio-audit`: the ship check. owns scope, evidence, domain coverage, deduplication, and the final verdict.
- `asbuilt`: derives a design system from existing code, conforms code back to it, and owns the design-system package format.

### foundations

- `ui-principles`: supplier. spacing, type, and layout anatomy.
- `better-accessibility`: supplier. keyboard, focus, semantics, forms, assistive technology, zoom, and reduced motion.
- `better-layout`: supplier. grouping, alignment, reading order, adaptivity, safe areas, and rtl.
- `better-typography`: supplier. font systems, hierarchy, and text behavior.
- `oklch-skill`: supplier. color math, ramps, gamut, contrast, and semantic color.
- `better-colors`: supplier. color-system building and audit: ramps, role tokens, borrow ban, measured contrast.
- `gradients`: supplier. color-space choices and recipes.
- `responsive-craft`: watch. its workflows hardcode breakpoints and durations.
- `loading-states`: watch. its patterns carry durations.
- `reference-patterns`: watch. it carries motion numbers.
- `preflight`: supplier. a static design and accessibility review of a component or page, separate from the `scripts/preflight.ts` build gate.
- `wip-senior-audit`: supplier. the live-site pass inside `studio-audit`.
- `better-interface`: supplier. one cross-discipline review over the `better-*` skills; `studio-audit` remains the ship check.
- `interface-review`: supplier. change-scoped interface review of a branch, PR, or uncommitted diff. user-invoked.
- `explain-interface`: supplier. reverse-engineers how a site or effect was built, for reference intake. user-invoked.

### craft and writing

- `better-writing`: supplier. product voice, labels, errors, and empty states.
- `better-ui`: watch. surface and icon craft. its motion recipes moved to `better-motion`.

### motion

every motion supplier carries concrete durations, springs, and easings.
they are examples; tuned numbers land in `rules.md`.

- `emil-design-eng`: supplier. the taste anchor.
- `improve-animations`: supplier. codebase motion audit and fix plans. read-only.
- `review-animations`: supplier. strict motion review of one diff or surface.
- `find-animation-opportunities`: supplier. where motion belongs, and where it doesn't. read-only.
- `animate`: supplier. builds a new animation decision by decision.
- `better-motion`: watch. whether to animate, with exact values for press, enters, exits, icon swaps, shared layout, and drag. its numbers yield to `rules.md`.
- `interface-craft`: supplier. storyboard notation, critique, and tuning patterns.
- `css-interaction-tips`: supplier. press feel, popover origins, and hover bugs.
- `framer-motion`: supplier. code-phase animation patterns (the library is now published as `motion`).
- `view-transitions`: supplier. native shared-element transitions.
- `animation-vocabulary`: supplier. names for motion, for writing briefs.
- `interface-sound`: supplier. audio feedback.
- `mobile-native`: supplier. platform-layer fixes that make web apps feel native on phones.

### graphics

- `shader-lab`: supplier. webgpu compositions, as garnish only (invariant 7).
- `funky-shadow`: supplier. dithered oklab shadows, as garnish only. in shipped code it is a runtime dependency.

### systems

- `nothing-design`: opt-in. a full visual system, never auto-applied.
- `swiss-design`: opt-in. reference doctrine.
- `muller-brockmann-grid-systems`: opt-in. reference doctrine.
- `apple-design`: opt-in. apple interaction principles translated to the web. lives in `design/emil/`.

### tools and kits

- `figma-mcp`: supplier. reading and generating from figma files.
- `paper`: supplier. the paper canvas workflow; mechanics are in `practices/paper.md`.
- `wiretext`: supplier. ascii wireframes before canvas or code.
- `build-design`: supplier. design-to-code that maps every value to an existing token and compares the build to the design frame by frame. written for figma; with paper, read values through the paper mcp.
- `state-machine`: supplier. a throwaway route that renders every reachable state of one component behind a switcher. user-invoked.
- `break`: supplier. a throwaway stress page of one component under every reachable scenario. user-invoked.
- `variant`: supplier. three on-purpose variants of one piece behind a picker on the real page. user-invoked.
- `dialkit`: supplier. the tuning instrument: how better motion numbers get found, never a source of them.
- `interface-kit`: supplier. a dev-only style-editing overlay.
- `agentation`: supplier. a dev-only annotation toolbar.
- `agentation-self-driving`: supplier. autonomous critique through that toolbar. critique is input, not law.
- `component-libraries`: supplier. the shelf of saved component libraries, for behavior and anatomy.
- `fluid-functionalism`: supplier. an installable animated registry. its spring values ship as a runtime dependency or not at all.
- `pretext`: supplier. deterministic text measurement.
- `design-tools`: supplier. the index of design tools.
- `spec-map`: supplier. turns a spec into a system-map diagram.
- `cmyk-proof`: supplier. cmyk proofing for print work designed on screen.
- `rams`: opt-in. an external review service.

## mcps

- figma: reading or writing real figma files.
- paper: designing on the paper canvas.
- claude-in-chrome: a live browser as the surface, including reading paper's inspector state.
- mobbin: reference anatomy from shipped apps. anatomy only; the skin stays ours.

## tools and plugins outside cortex

- leva: a dev-only react parameter panel for general controls. dialkit stays the default for motion and visual tuning.
- paper-desktop plugin: ships its own `code-to-design` and `design-to-code` skills, outside cortex.
- three.js: no skill yet. learn it on the first real pull.
- `@shadcn/lint`: house (promoted 2026-12-07 after a clean trial in two `cva-utilities` projects). the lint gate for `cva-utilities` projects, beside preflight (`doctrine/enforcement.md`, lint gate).
- `system-atlas`: supplier, evaluating, not installed. an interactive map of a system that is still being designed, with a generated text twin and questions tracked by id. narrowed to that gap: `spec-map` keeps the static, hand-edited spec map. its isometric look is its own, never a house style.

## saved resources

the operator keeps a wider shelf of saved resources outside cortex, in
their notes vault: component libraries, fonts, tools, references, and
inspiration, one note per resource with its link and why it was saved. the
machine's own agent instructions give its location, and a `memory-search`
tool, where one is installed, finds notes by meaning.

- check the shelf when choosing a library, font, tool, or reference, and
  say a suggestion came from it.
- a saved resource is a candidate, never a standard. adopting one goes
  through `doctrine/tool-intake.md`.
- the shelf is read-only from project work. saving or changing a resource
  goes through the operator's own notes route.
