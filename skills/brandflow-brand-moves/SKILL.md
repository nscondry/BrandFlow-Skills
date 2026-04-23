---
name: brandflow-brand-moves
description: Commit a page plan to 1–3 named brand moves (defined in the user's style-guide.md §0.1) via a Register bullet before any design-tool mutation. Use whenever designing or updating a page to prevent brand-silent output — pages that are token-compliant but un-branded. The Register forces the plan to name which moves this page deploys, where they land, what job each does, and to explicitly withhold moves not deployed with a reason.
---

# brandflow-brand-moves

Design sessions that apply tokens and components correctly can still produce pages that feel brand-silent — structurally correct, token-compliant, utterly un-branded. The failure mode is *silent absence*: a page that opts out of the brand's visual moves without naming the choice, so the page reads as "a lo-fi re-typeset in the brand's font." This skill forces a page to commit to its moves before building, citing the canonical moves defined in `style-guide.md` §0.1.

Pairs with `brandflow-section-plan` (Context, Audience, Goal, Bridge, Reuse), `brandflow-tokens-first` (every value is a token), and `brandflow-component-first` (every element is a component). Fires at the same time as `brandflow-section-plan` but adds one required bullet — the Register — before any mutation call.

## What a brand move is

A brand move is a **named, repeatable visual decision that is distinctive to the brand** — something the brand does that a token-correct generic page would not. Moves live in `style-guide.md` §0.1. Each move has:

- **Name**: a kebab-case identifier.
- **Job**: one line stating what argumentative or emotional work the move does.
- **Constraints**: where the move does and does not apply.
- **Precedent**: the page (usually the homepage) where the move is canonical. Every later use cites this precedent.

Examples of the *shape* of a move (not prescriptions — your brand defines its own):
- A layout move (e.g. asymmetric column splits where narrow argues, wide evidences).
- A photographic treatment (e.g. full-bleed atmospheric grounds behind a UI panel).
- A chromatic constraint (e.g. the accent color used for exactly one job per page).
- A typographic voice (e.g. a mono-caps eyebrow over every display line).

A move is **not** any of the following: a token (that's `style-guide.md` §1–4), a component (that's `components.md`), a copy pattern (that belongs in your voice guide), or a generic best practice ("use whitespace" is not a move).

If your `style-guide.md` §0.1 is empty, this skill has nothing to enforce. Run `brandflow-bootstrap` to define your moves, or stop this skill until §0.1 is populated.

## When this fires

Any request to design, update, or replace a page or section. That includes every case where `brandflow-section-plan` fires.

Specifically at the **page level**: when starting a new artboard or fully replanning an existing one, the Register is posted once, at page-plan time, and inherited by every section plan inside that page.

## Workflow — at page-plan time

### 1. Read the canon (read-only)

Before posting the Register:

- Read `style-guide.md` §0.1 — the full list of your canonical moves. You must know every move by name.
- Screenshot the target lo-fi or v1, and screenshot the homepage (or whichever page the precedents cite) at comparable sections.
- Read `components.md` — some moves are embodied in specific components.
- Identify the semantic roles on the page being planned (page entry, navigation chrome, decision moment, aggregate summary, CTA, footer, etc.). Moves get assigned per role.

### 2. Post the Register in the page plan

The Register is placed immediately after the `Bridge` bullet and immediately before any section breakdown. **Every move defined in §0.1 must be accounted for as either active or withheld.** Silent absence is the failure mode this skill guards against.

```
- Register: <N> moves
  - <move-name>: at <location on this page>, does <job for this page's argument>, cites <precedent>
  - <move-name>: at <location>, does <job>, cites <precedent>
  - ...
  - Withheld: <move-name> — because <reason specific to this page>
  - Withheld: <move-name> — because <reason>
```

Defaults and rules:

- **N is 1–3 active moves** by default. Utility pages typically deploy 1–2; marketing pages 2–3. Going above 3 means the page is fighting for attention in too many places — justify in the plan or trim.
- **Every move in §0.1 is listed.** A §0.1 move missing from the Register is a bug in the plan.
- **Variants count independently.** If a move has sub-variants (e.g. `<move>.scene` vs `<move>.face`), the Register takes a position on each rather than on the umbrella.
- **Each active move names a location and a job.** "We'll use photography" is not a Register entry. "`<photo-ground-move>` at the persona rail, anchors 'this page speaks to you'" is.
- **Each active move cites a precedent.** The move has to have been made somewhere before (the homepage or equivalent anchor page). If no precedent exists, the move is probably wrong for this page — or the brand hasn't made the move yet and should be established on the anchor page first.
- **Withheld entries name a reason specific to this page.** "`<move>` — no parallel-beats section here" is valid; "didn't feel like it" is drift.

### 3. Inherit the Register into section plans

Each section plan produced by `brandflow-section-plan` inherits the page Register without restating it. A section that wants a move the Register did not name must **escalate**: either amend the page Register (post the new one in chat) or drop the move. Do not silently deploy an un-registered move at section time.

### 4. Review against the Register

After the page is built, before closing the artboard, post a one-line verdict per active move: did it do its named job? Reference the screenshot. Also re-check each withheld move: did anything on the page accidentally deploy it? If yes, that is drift — fix it or amend the Register.

## Adding a new move to the canon

If a page genuinely needs a move not in §0.1:

1. Do **not** deploy it on the page yet.
2. Propose the move on the brand's anchor page (homepage) — you need a precedent before a move exists.
3. Once the anchor page embodies the move, add an entry to `style-guide.md` §0.1 with name, job, constraints, and precedent. Append a line to the Changelog.
4. Only then deploy the move on the new page, citing the new §0.1 entry.

Inventing moves in the Register without §0.1 backing is exactly the drift this skill prevents.

## The Canon check (short version)

The canon is `style-guide.md` (tokens + moves) + `components.md` (components). When adopting a component from the library, its style-guide entry is authoritative — deploy it as specified. If a Register move adds visual weight that conflicts with a component's intent, the move is wrong, not the component. Escalate with the user before redefining a component.

## Common mistakes

- Posting the Register but not actually deploying its moves when writing HTML (the Register becomes theater).
- Posting without `Withheld` entries — only active moves, missing the silent-absence guard.
- Inventing moves that are not in §0.1. New moves require an anchor-page precedent first.
- Using a move without a precedent ("I thought this would be nice here") — that is how a page drifts from the brand even with tokens correct.
- Skipping the post-build review. Without it, the Register is a prediction, not a check.
- Assuming that a pretty token-correct page is enough. It isn't — that's the problem this skill exists to solve.
