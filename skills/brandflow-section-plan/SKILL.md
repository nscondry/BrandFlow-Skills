---
name: brandflow-section-plan
description: Write a five-bullet plan of attack before designing or updating any page, section, or component in a design tool (Paper MCP, Figma via MCP, or equivalent). Use when the user asks to design, redesign, extend, or revise a page or section, or when about to call any design-tool mutation (write_html / update_styles / duplicate_nodes / create_frame / etc.). The plan names Context, Audience, Goal, Bridge, and Reuse from components.md.
---

# brandflow-section-plan

Design sessions fail when an agent jumps to mutation calls (`write_html`, `update_styles`, etc.) without naming what the section is *for* and who it speaks to. This skill forces a short, structured plan before any design-tool mutation. It pairs with `brandflow-tokens-first` (every value is a token), `brandflow-component-first` (every element is a component), and `brandflow-brand-moves` (every page commits to 1–3 named brand moves).

## When this fires

Any request to design, update, or replace a page or section in a design tool. That includes:
- "Design the FAQ section."
- "Rework the who-it's-for section on the homepage."
- "Add a closing CTA to the pricing artboard."
- Any design-tool call that mutates nodes (`write_html`, `update_styles`, `duplicate_nodes`, `delete_nodes`, `set_text_content` on styled markup, `create_frame`, `rename_nodes` on a bespoke element, etc.).

## Prerequisites

Two files at the repo root:

- `style-guide.md` — the token vocabulary.
- `components.md` — the component registry.

If either is missing, stop and run `brandflow-bootstrap` before continuing. Do not design into a token/component vacuum — drift starts there.

## Workflow — do this before any mutation

### 1. Gather context (read-only calls)

Before writing the plan, ground yourself in what exists:

- List artboards / frames in the design file (tool-specific — e.g. `get_basic_info` in Paper).
- See what the user is focused on (e.g. `get_selection`).
- Screenshot the target artboard **and** at least one neighboring section (above and below) so the plan reflects what the section sits inside.
- Read structural summary / layer tree on the target artboard when the section already has structure to amend.

Also read, from the repo:
- `style-guide.md` — the token vocabulary you must stay inside.
- `components.md` — the components you may reuse.

### 2. Post the plan as a chat message

Post five bullets. Not a document. No preamble. Fill every field.

```
**Plan of attack — <section name>**
- Context: <target artboard + what sits directly above and below, and what pattern that neighbor used>
- Audience: <who this speaks to at persona level, one sentence, named persona when known>
- Goal: <what the section must accomplish in the user journey — retire objection, earn next scroll, qualify in/out, anchor proof, etc>
- Bridge: <the one-line translation from internal/strategic framing to what a real user reads on this section>
- Reuse: <comma-separated list of component IDs from components.md that will be used; mark any new component as NEW — that triggers brandflow-component-first>
- Brand Moves: 1-3 brand moves that you will apply to this section, with brief rationale for how and why they fit here.
```

Rules for the plan:

- **Concrete context**, not generic. Not "the homepage" → name the artboard, name what sits above and below, and name the component patterns those neighbors used.
- **Named audience**, not "our users." Give a one-sentence persona with at least one observable behavior or state (not aspirational demographics).
- **Functional goal**, not aspirational. "Retire the 'is this for me?' objection before pricing lands." Not "communicate value."
- **Bridge is the hardest field.** It is where internal strategic language (from memos, briefs, prior chats) becomes copy that speaks to the persona. If you cannot state the bridge in one line, the section's job is not yet clear.
- **Reuse list** draws from `components.md`. Mark any element not in the registry as `NEW: <proposed-id>` in kebab-case. New components are encouraged — the `NEW:` marker hands the component off to `brandflow-component-first` so it gets built in the library and documented, instead of inline on the page. No approval gate for new components.

### 3. Persist the plan (recommended)

Chat output evaporates on context reset. If a later turn retries a mutation or a different agent picks up the page, the plan has to be re-derived from memory — that is how drift sneaks in.

Prefer persisting the plan (and the page-level Register from `brandflow-brand-moves`) to a file:

- `plans/<artboard-id>.md` — one file per page artboard.
- Contains the full plan-of-attack bullets, the Register, and a link back to the screenshot references used.
- Updated in place if the plan changes materially. Old versions stay in git.

If the environment has no filesystem (chat-only), keep the plan inline and be explicit that it is ephemeral — any mid-design context reset means re-running the plan.

### 4. Proceed

- The plan is a ground-truth check, not a request for permission.
- If the plan surfaces a genuine fork (two valid bridges, two reuse strategies where the choice shapes the page), ask one focused clarifying question before continuing.
- If `Reuse` contains a `NEW:` entry, hand off to `brandflow-component-first` — build the component in the library, document it, then instantiate.
- If a needed **token** doesn't exist, that is the one thing worth pausing on — hand off to `brandflow-tokens-first` to propose the token addition and get confirmation.
- If the page-level plan has not yet registered its brand moves, hand off to `brandflow-brand-moves` to post the Register before any mutation.

## What the plan is not

- Not a document. Five bullets in chat. If the plan is longer than a scroll, it is the wrong plan.
- Not a request for permission. You are grounding yourself, not asking the user to approve the design.
- Not a substitute for research. If the plan cannot be filled in because the audience or goal is genuinely unknown, that is a research question, not a design question — surface it explicitly.

## Common mistakes

- Skipping the plan because "it's a small change." Small changes still have audience and goal; drift starts here.
- Posting the plan and then immediately writing HTML without pausing on `NEW:` components.
- Writing the plan from memory without screenshotting neighbors. The plan must reflect what the section actually sits inside.
- Letting `Bridge` restate `Goal`. Bridge is a copy decision, Goal is a job-to-be-done decision.
- Naming only primary audience. If a secondary audience will also read the section, name them — a section that reads well to one audience and insults another is worse than a bland section.
