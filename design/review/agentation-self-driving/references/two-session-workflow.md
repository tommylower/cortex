# Two-Session Self-Driving Workflow

Full autonomous design review: one agent critiques, another fixes.

## Prerequisites

- Agentation toolbar installed on the target page
- Toolbar mounted with `endpoint="http://localhost:4747"` (or the server's custom URL); without it, annotations stay local
- MCP server (`npx -y agentation-mcp server`) registered with the Fixer's agent, running and connected (toolbar shows "MCP Connected")
- Link proven once: a test annotation comes back from `agentation_get_all_pending` with the exact comment and page
- `agent-browser` skill installed

## Setup

### Terminal 1 — The Critic (this skill)

```bash
claude
> /agentation-self-driving
```

This session opens the headed browser, scans the page, and adds design annotations. The user watches the browser as the agent navigates and critiques.

### Terminal 2 — The Fixer

```bash
claude
> Watch for agentation annotations and fix each one. Use agentation_watch_annotations
> in a loop. For each annotation: call agentation_acknowledge, read the target code,
> make the fix, then call agentation_resolve with a summary of what you changed.
```

This session blocks on `agentation_watch_annotations`, receives each annotation as it's created by Terminal 1, and edits the codebase to address the feedback.

## How It Connects

1. Critic adds annotation → the toolbar sends it to the server at its `endpoint`
2. Fixer's `agentation_watch_annotations` unblocks with the new annotation
3. Fixer reads the annotation (element path, CSS selectors, feedback text)
4. Fixer greps the codebase using the selectors/component names
5. Fixer calls `agentation_acknowledge`, makes changes, then calls `agentation_resolve` with a summary
6. Fixer loops back to `agentation_watch_annotations`

## Flow Diagram

```
Browser (visible)          Terminal 1 (Critic)         Terminal 2 (Fixer)
─────────────────          ───────────────────         ──────────────────
User watches cursor    →   Scrolls, clicks elements   Blocking on watch...
Annotation dialog      →   Fills critique, clicks Add
                           Annotation auto-sends  →   Receives annotation
                                                      Reads code, makes fix
                                                      Resolves annotation
                           Moves to next element  →   Blocking on watch...
```

## Tips

- Start the Fixer session first so it's ready when annotations arrive
- The Critic can add annotations faster than the Fixer processes them — that's fine, they queue up
- If the page hot-reloads from Fixer's changes, the Critic may need to re-expand the toolbar
- The toolbar's `endpoint` and the Fixer's MCP server must use the same server and port (default 4747)
