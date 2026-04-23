---
name: brandflow-bootstrap
description: Bootstrap a repo for the BrandFlow skills by producing style-guide.md and components.md from whatever the user already has — Figma MCP, a Figma Variables export, a brand book PDF, a live site, or nothing. Use when the user installs BrandFlowSkillsPack and does not yet have both files at the repo root, or when the user explicitly asks to "set up BrandFlow" / "bootstrap BrandFlow."
---

# brandflow-bootstrap

The other BrandFlow skills (`brandflow-section-plan`, `brandflow-brand-moves`, `brandflow-tokens-first`, `brandflow-component-first`) all depend on two files at the repo root: **`style-guide.md`** (the tokens) and **`components.md`** (the component registry). Without those, the other skills will stall on their first call.

This skill's job is to make those two files exist and be right — on-rails, from whatever the user already has. It is the one skill that takes the user somewhere instead of guarding a mutation.

## When this fires

- The repo root is missing `style-guide.md`, `components.md`, or both — and the user is about to start a design task.
- The user says "bootstrap BrandFlow," "set up the style guide," "initialize the design system," or similar.
- The user just installed the pack (README links this skill as step 1).

Do **not** fire if both files already exist and the user is asking for a specific design change. In that case, the other skills handle it.

## Workflow

### 1. Detect state

Check the repo root (the directory containing `.git`, or the agent's current workspace root) for:

- `style-guide.md`
- `components.md`

Report what you found in one line. Then branch:

- **Both present** → report that BrandFlow is already bootstrapped. Offer three follow-ups: "audit the current files against the BrandFlow template," "add missing sections," or "exit." Do not overwrite silently.
- **One present, one missing** → skip ahead to produce just the missing one.
- **Both missing** → continue to step 2.

### 2. Pick the source

Post this menu verbatim, then wait for a choice. Do not assume — different teams have wildly different inputs.

```
Which source do you have for this brand? Pick the most robust available.

1. Figma file + `user-figma` MCP connected        (best — semantic names come for free)
2. Figma Variables export JSON                     (good — tokens only, no components)
3. Brand book PDF / design doc                     (decent — human-written, needs extraction)
4. Live website URL                                (decent — numerical truth, no semantic names)
5. Nothing — start from scratch                    (minimum viable, ~5 minutes)

6. Hybrid: I have both Figma and a live site       (recommended if available)
```

Ask for the choice. If they pick hybrid, run paths 1-or-2 first, then path 4 as a diff pass.

### 3. Run the chosen sub-flow

Each sub-flow below ends by writing `style-guide.md` and `components.md` at the repo root, using the two skeletons shipped in this skill at `templates/style-guide.template.md` and `templates/components.template.md`.

**Confirm before writing.** Do not write the final files on the first pass. Use one of these approaches, in order of preference:

1. Write the drafts to `drafts/style-guide.draft.md` and `drafts/components.draft.md` in the repo, then ask the user to review. On approval, move them to the repo root. This is the durable option — the drafts survive context resets.
2. If the environment has no filesystem (chat-only), paste the full markdown inline in chat and ask for approval before writing.

Do not claim files have been written if they haven't. Do not skip the confirmation step because it feels slow — bootstrap runs once per repo.

---

#### Path 1 — Figma MCP (best)

**Preconditions:** `user-figma` (or equivalent Figma MCP) is connected. If not, fall back to Path 2.

**Steps:**

1. Ask the user for the Figma file URL or key.
2. Call the Figma MCP to list pages. Identify the foundations/tokens page (names like "Foundations", "Tokens", "Styles", "Variables", "Library") and the components page (names like "Components", "Library", "UI Kit").
3. Pull:
   - Variables / color styles → §1 Color.
   - Text styles → §2 Typography (one `type.*` row per text style, preserving the Figma name as the role name when sensible).
   - Effect styles (shadows) → §3 Surfaces, radii, shadow.
   - Grid / spacing constants, if any → §4 Spacing.
   - Component list → `components.md` entries (name, purpose from the description field, variants from variant properties).
4. Render screenshots of the foundations page and the components page for visual verification — `Read` them.
5. Fill out `templates/style-guide.template.md`:
   - Replace the `EXAMPLE — delete` blocks with the real tokens.
   - **Leave §0.1 Canonical moves as a prompt for the user** — moves are strategic, not extractable. See step 4 below.
   - For any role in the template that Figma did not cover (e.g. "display" type role), leave it as a `TODO:` line explaining what's missing.
6. Fill out `templates/components.template.md` with one entry per Figma component. For each: name, purpose (from description or one-line guess), tokens used (inferred from the styles attached), variants (from the Figma variant properties), use/don't-use (leave as `TODO:` unless the component has a description that says so).

---

#### Path 2 — Figma Variables export JSON

**Preconditions:** user ran `Libraries → Variables → ⋯ → Export to JSON` in Figma (requires Figma Pro+).

**Steps:**

1. Ask the user to attach or paste the exported JSON.
2. Parse collections and modes. Map:
   - `color/*` → §1 Color. If the export separates semantic names (`brand/primary`) from raw values (`palette/blue/500`), prefer the semantic layer for the token name.
   - `font/*` or `type/*` → §2 Typography.
   - `radius/*`, `shadow/*` → §3.
   - `space/*`, `size/*` → §4.
3. Components are not in the export. Ask the user for:
   - A screenshot of the components page in Figma, or
   - A list of component names, or
   - Permission to leave `components.md` minimal for now (the `brandflow-component-first` skill will grow it organically from the first page onward — this is a valid starting state).
4. Fill the templates. Same rule as Path 1 about §0.1 canonical moves.

---

#### Path 3 — Brand book PDF / design doc

**Preconditions:** user attaches a PDF or doc.

**Steps:**

1. Read the attached document.
2. Extract colors (look for "palette", "color system", hex grids), typography ("type scale", font sizes), spacing ("grid", "spacing system"), and any named components or moves.
3. Fill the templates. Anything the PDF didn't cover becomes a `TODO:` line — do not invent values.
4. Show the draft and explicitly flag every `TODO:` with a one-line question ("What's the accent color?" "Is there a shadow token?" etc.). Brand books are often typography-heavy and token-light — expect TODOs.

---

#### Path 4 — Live site URL

**Preconditions:** the user has `brandflow-site-screenshot` (shipped in this pack) or the agent can run Node + `shot-scraper`.

**Steps:**

1. Ask the user for 2–4 URLs: the homepage and 2–3 interior pages with distinct visual patterns.
2. For each URL, run (from `~/.cursor/skills/brandflow-site-screenshot/scripts/` or `~/.claude/skills/brandflow-site-screenshot/scripts/`):
   ```bash
   ./capture.sh        <url> ./captures
   ./extract_tokens.sh <url> ./captures/<slug>.tokens.json
   ```
   If the screenshot scripts aren't available (no shell, no Node, or the pack isn't installed), ask the user for 3–4 manual screenshots — hero, an interior page, and a component-heavy page (pricing, dashboard, docs) — and proceed from those. You lose the `extract_tokens.sh` JSON (CSS custom properties, ranked colors) and have to eyeball hexes and font stacks, but the rest of the path still works.
3. `Read` every PNG and every tokens JSON into context (or every PNG alone, in the manual-screenshot fallback).
4. Draft `style-guide.md`:
   - §1 Color: use the top ~6 colors by painted area from `backgroundColors` + `textColors`. **Ask the user which is primary vs accent** — the extractor ranks by painted area, so a giant hero background may outrank the real brand color.
   - §2 Typography: use `fontFamilies` (top 1–2), and build `type.*` rows from the `headings` array + the dominant body size.
   - §3: use `cssCustomProperties` if the site exposes `--shadow-*` / `--radius-*`; otherwise leave as `TODO:`.
   - §4: use `cssCustomProperties` if a `--space-*` scale exists; otherwise infer from gap/padding seen in the PNGs.
5. Draft `components.md` from what you can see in the PNGs — cards, tiles, buttons, nav rows, hero patterns. Name each with a kebab-case id. Purpose is one line. Tokens are your best guess. Leave variants/use-don't-use as `TODO:`.
6. Explicitly surface: "live-site extraction gives numerical truth but no semantic names — please review the drafts for `primary vs accent`, component names, and variant labels."

---

#### Path 5 — From scratch

**Preconditions:** none. User has no assets.

**Steps:**

1. Ask five short questions, one at a time:
   1. "What's the primary color?" (1 hex)
   2. "What's the accent color?" (1 hex, can be "same as primary" for a monochrome brand)
   3. "What's the body text color?" (1 hex — recommend a dark neutral, not pure black)
   4. "What's the type family?" (one family name — recommend a single system font if the user can't name one)
   5. "Name one thing your brand does visually that other brands don't." (this becomes the first entry in §0.1 Canonical moves — a real one, not a generic one)
2. Fill the templates with those five answers. Everything else defaults:
   - Spacing scale → `4 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 96` (drop values that won't be used).
   - One radius (`8` or `12`), one shadow (`0 2px 8px rgba(0,0,0,0.06)`).
   - Type scale → 4 roles (`type.display`, `type.module-title`, `type.body`, `type.meta`).
3. Keep `components.md` almost empty — one header and changelog. `brandflow-component-first` will grow the library from the first page onward. This is the correct starting state for "from scratch" — not a bug.

---

### 4. §0.1 Canonical moves — separate pass (all paths)

Brand moves cannot be extracted from any automated source. After the tokens are in place, do a dedicated pass:

1. Ask the user to name 1–3 visual decisions that are distinctive to the brand and repeat across pages. Give them the format: `<kebab-case-name>: <one-line job>; precedent at <page + where>`.
2. If the user can name zero, that is diagnostic, not a failure. Write a single `TODO: define canonical moves` line in §0.1 with this note:
   > No canonical moves defined yet. `brandflow-brand-moves` will stall until at least one move is named. A brand with no moves is a brand designing in a vacuum — this is worth spending 15 minutes on before opening the design tool.
3. Populate §0.1 in `style-guide.md`. Each move needs: name, one-line job, constraints (where it does/doesn't apply), homepage precedent (can be "TBD" on a pre-homepage project).

### 5. Write the files + verify

1. Confirm with the user: "Ready to write `style-guide.md` and `components.md` at the repo root?"
2. On confirmation, write both files.
3. Run one sanity check: does `brandflow-tokens-first`'s property → section mapping resolve? (§1 Color present, §2 Typography present, §3 Surfaces present, §4 Spacing present — even if some have TODOs.)
4. Print this exact closing message:

   > BrandFlow bootstrap complete.
   > - `style-guide.md` written with N tokens (X TODOs).
   > - `components.md` written with N components.
   > - §0.1 Canonical moves: M defined.
   >
   > Next: open your design tool and ask for your first section. `brandflow-section-plan` and the others will fire automatically. If §0.1 is empty, add moves before `brandflow-brand-moves` can enforce them.

## What not to do

- **Do not invent tokens or moves to fill TODOs.** A TODO the user resolves is better than a made-up value that survives.
- **Do not skip the user confirmation before writing files.** Bootstrap runs once per repo; getting it approved is cheap, getting it wrong is expensive.
- **Do not concat all five paths into one megaflow.** Pick one based on the user's answer.
- **Do not run the live-site path on the raw HTML alone.** Always run `capture.sh` + `extract_tokens.sh` first. Describing a site from HTML is where hallucinations start — that's why `site-screenshot` exists in this pack.

## Templates

Two skeletons ship with this skill:

- `templates/style-guide.template.md` — use as the starting shape for every path. Sections match what the other BrandFlow skills reference by name.
- `templates/components.template.md` — component entry format + empty registry.

Copy them, fill them, write them. Do not deviate from the section numbering (§0.1, §1, §2, §3, §4, §5) — the other skills reference those headings directly.
