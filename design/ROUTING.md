# Design Routing

Use this before choosing a design skill. The goal is predictable routing: pick the shelf by the user's job, then load the named skill.

Studio's `inventory.md` is the index of record. This table is a quick router and defers to it on any conflict. New tools enter through studio's `doctrine/tool-intake.md`, which updates the inventory first.

## First Choice

| User Need | Skill |
| --- | --- |
| General design-system spacing, type, and layout defaults | `ui-principles` |
| Accessibility implementation or focused review | `better-accessibility` |
| Layout structure, grouping, alignment, safe areas, or RTL | `better-layout` |
| Typography, fonts, hierarchy, wrapping, or truncation | `better-typography` |
| UX writing, labels, errors, settings, or empty states | `better-writing` |
| Surface, icon, border, shadow, or radius polish | `better-ui` |
| Whether something should animate, and its duration, easing, enter, exit, or drag | `better-motion` |
| Responsive build or mobile fix | `responsive-craft` |
| Loading, pending, empty, skeleton, progress state | `loading-states` |
| Reference-site pattern inspiration | `reference-patterns` |
| Color conversion, palette, contrast, semantic color, Tailwind OKLCH | `oklch-skill` |
| Gradient construction or glow effect | `gradients` |
| React animation with Framer Motion | `framer-motion` |
| Native route/shared-element transitions | `view-transitions` |
| Name an unknown motion effect | `animation-vocabulary` |
| Build a new animation or transition | `animate` |
| Sound feedback | `interface-sound` |
| UI polish, taste, interaction feel | `emil-design-eng` |
| Audit every animation in a codebase and plan fixes | `improve-animations` |
| Review motion in one diff or surface | `review-animations` |
| Find places that should animate | `find-animation-opportunities` |
| Web app feels wrong on a phone (100vh, tap flash, input zoom) | `mobile-native` |
| Sonner toast setup, styling, or bugs | `component-libraries` (`references/sonner.md`) |
| Storyboard animation, DialKit-oriented tuning, critique | `interface-craft` |
| Small CSS interaction fix | `css-interaction-tips` |
| Final senior-designer audit when UI feels done | `studio-audit` |
| Static final UI/a11y/AI-slop pass | `preflight` |
| Live full-site UX audit | `wip-senior-audit` |
| Browser annotation review with Agentation | `agentation-self-driving` |
| Paper / paper.design canvas work | `paper` |
| Explicit Rams skill, MCP, or GitHub review | `rams` |
| Opt-in Swiss, Nothing, or Muller-Brockmann system | `design/systems/*` |
| Opt-in Apple fluid-interaction reference | `apple-design` |
| Extract/conform a design-system package from code | `asbuilt` |
| Choose among saved UI component libraries or registries | `component-libraries` |
| Bring in shadcn-compatible animated components | `fluid-functionalism` |
| Figma, Wiretext, Shader Lab, overlays, text measurement | `design/tools/*` |

## Shelf Meanings

- `foundations/`: baseline principles and layout workflows used by many designs.
- `color/`: color math, palettes, gradients, and token color decisions.
- `emil/`: every Emil Kowalski skill in one place; `emil/README.md` picks the right one.
- `motion/`: animation primitives, transition APIs, and sound.
- `craft/`: taste, polish, critique heuristics, and interaction quality.
- `review/`: explicit audit and annotation workflows.
- `systems/`: opt-in visual systems; never auto-apply.
- `workflows/`: end-to-end design-system operations.
- `kits/`: component-kit or registry-backed UI systems.
- `tools/`: installable helpers, MCPs, overlays, and packages.

## Rules

- Do not use `systems/` unless the user asks for that named style.
- Do not use `tools/` when the user only needs judgment; use `craft/` or `review/`.
- Use `review/` when the requested output is findings, annotations, scorecards, or a design-audit report.
- Use `craft/` when the requested output is better code, better interaction feel, or a critique heuristic.
- Use `studio-audit` when the user says the work is done and wants the full final pass; it orchestrates the narrower review and craft skills instead of replacing them.
