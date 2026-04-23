---
name: brandflow-component-first
description: Treat components as the unit of work in the design tool (Paper MCP, Figma via MCP, or equivalent), and treat the component library as something that should grow. Use when designing or updating any page or section that benefits from repeatable elements. Agents are encouraged to invent new components freely — the contract is only that new components are built on the Components library artboard (or Figma library page), use only tokens from style-guide.md, and are registered in components.md before being instantiated on a page. No approval gate.
---

# brandflow-component-first

Pages are compositions of components. The library is expected to grow — every session should be able to add new components whenever a page needs one. The discipline is not "don't invent." The discipline is: if you invent, do it in the right place and write it down.

The system's strictness lives in the primitives (see `brandflow-tokens-first`). Because tokens are finite and fixed, components can be abundant. That trade is intentional: infinite combinations, zero drift.

Pairs with `brandflow-section-plan` (the plan's `Reuse` list surfaces new components) and `brandflow-tokens-first` (components are built from tokens only, no exceptions).

## Posture

- **Compose readily.** If a section wants a new element, build it. Do not force-fit an existing component that almost works.
- **No approval gate.** You do not need to ask permission to add a component. You need to put it in the right place and document it in the same turn.
- **One-offs become components, too.** If it has structure, it is a component. Even if it appears once today. Future pages will reuse it.
- **Variants are cheap.** Add a variant the moment a use case meaningfully differs; you do not need two existing uses to justify it.
- **The only sin is silent drift.** A new element built inline on a page artboard with no library entry is the one thing this skill prevents.

## When this fires

- The plan-of-attack lists a `NEW:` component.
- A section needs a repeatable element (row, tile, card, pill, module) that doesn't match an existing component exactly.
- You catch yourself about to write HTML for a non-trivial element directly into a page artboard instead of into the component library.

## Prerequisites

- `components.md` at the repo root. If missing, run `brandflow-bootstrap`.
- A dedicated **component library surface** in your design file — in Paper, an artboard named `00 — Components library` (or equivalent); in Figma, a Components page. The `brandflow-bootstrap` skill creates or names this surface; otherwise agree on its name and record it in `components.md` before building anything.

### Choosing a library surface by output format

The library surface just needs to be a named, separate container that pages reference — not a specific tool. Map it to whatever the deliverable is:

| Deliverable | Library surface |
| --- | --- |
| Multi-page design file (Paper, Figma, Sketch, etc.) | A dedicated artboard / page (`00 — Components library`, `Components`, or similar) |
| Single HTML prototype | A `components/` directory at the project root, one file per component, with a `components/index.html` that renders every specimen on one page |
| Component framework (React, Vue, Svelte) | The existing component directory (`src/components/`, `app/components/`), one component per file; the "specimen" is whatever the framework's preview tool renders |
| Storybook / Ladle / similar | Automatic — each `*.stories.*` file is the specimen; the sidebar is the library surface |
| Chat-only / no filesystem | A pinned `components.md` section the user holds between turns; specimens are fenced code blocks labeled with `<component-id>` |

Whichever surface you pick, record the choice in `components.md` in one line at the top (e.g. "Library surface: `00 — Components library` artboard" or "Library surface: `components/` directory, index at `components/index.html`") so the next agent doesn't have to re-decide.

## Workflow

### 1. Check `components.md` first

Read `components.md` at the repo root. For each element in the section, ask: does an existing component cover this, or a small variant of it?

- If yes → skip to step 3 (instantiate).
- If no → step 2 (build it in the library). Do not overthink the decision — if an existing component would need to stretch awkwardly to fit, just make a new one.

### 2. Build the new component on the library surface

Identify the library artboard / page by name (not by transient id) so the reference is stable across sessions.

Then, in one pass:

1. Write the specimen into the library surface as a self-contained group. One visual group per call. Use only tokens from `style-guide.md` — if you need a value that isn't a token, follow `brandflow-tokens-first` before continuing.
2. Rename the specimen frame to exactly `<component-id>` in kebab-case. If your convention includes a labeled wrapper (e.g. `<component-id>-entry` with a mono label above), use it consistently.
3. Add an entry to `components.md` in the existing format — purpose, tokens used, variants, use / don't-use guidance. Append a line to `## Changelog`.
4. If your `style-guide.md` includes a §5 component-spec registry (recommended), add a matching spec row there too and append a line to its Changelog.
5. Screenshot the specimen and self-review against the tokens — spacing, typography, contrast, alignment.

Announce the new component in chat once it is in place, one line:

> Added component `<component-id>` to library + docs.

You do not need to wait for confirmation before building it. If the user wanted a different shape, they will redirect after the fact — and because the component is isolated in the library, that redirect is cheap.

### 3. Instantiate on the page

Prefer duplication (`duplicate_nodes` in Paper, instance creation from the library in Figma) over re-writing HTML. Instances stay cheap and consistent.

1. Locate the specimen by name in the component library.
2. Duplicate / instance it into the target page artboard or section frame.
3. Adjust the instance only for documented variant switches (selected vs unselected, compact vs default, etc.) and for copy via `set_text_content`.
4. Do **not** re-style structural values on the instance. If a component doesn't fit the page, the fix lives in the library (add a variant, relax the component), not on the page.

### 4. Variants

A variant is any documented alternative form of a component (size, color state, selected state, with/without an optional slot). Add variants eagerly — as soon as a second context wants the component shaped differently, lift the difference into a variant on the library surface and list it in `components.md`.

If you build a variant, label it on the library surface next to the default specimen (e.g. `<component-id> · compact`) so other agents can see it.

## What not to do

- **Don't build a bespoke element inline on a page artboard.** Even as a "quick draft." Drafts that ship become drift.
- **Don't stretch an existing component awkwardly to avoid creating a new one.** Creating is cheap; stretching is expensive and hides the real pattern.
- **Don't skip the `components.md` entry.** The registry is the contract. An undocumented component does not exist — the next agent will rebuild it from scratch.
- **Don't duplicate a component and then heavily re-style the copy on the page.** That's a new variant; go promote it in the library.

## Example flow

Plan-of-attack surfaces `Reuse: <existing-component-a>, <existing-component-b>, NEW: <new-component-id>`.

Steps:

1. Check `components.md` — `<new-component-id>` is not there. Confirmed new.
2. On the component library surface, write the specimen using only tokens from `style-guide.md` (e.g. a portrait tile, a title in the module-title type role, a caption in the meta type role, a dividing rule token).
3. Rename the outer frame to `<new-component-id>` with your convention's labeled wrapper.
4. Add `<new-component-id>` to `components.md`: purpose, tokens (list each token role used), variants (default + any needed now), use / don't-use. Append changelog line.
5. If §5 of `style-guide.md` is the spec registry, add the matching row and changelog line there.
6. Switch to the target page artboard, duplicate the specimen N times (one per instance), `set_text_content` for each.
7. Post in chat: "Added component `<new-component-id>` to library + docs."
