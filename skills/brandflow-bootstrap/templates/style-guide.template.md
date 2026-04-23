# Style guide — <your brand name>

> **Template.** Fill each section in, replacing `<placeholders>` with real values. Delete the `TEMPLATE NOTE:` lines after you've read each one — they exist to explain *why* the section is here.
>
> The BrandFlow skills (`brandflow-tokens-first`, `brandflow-brand-moves`, `brandflow-component-first`) reference this file by section number. Keep the §0 / §1 / §2 / §3 / §4 / §5 numbering intact.

---

## §0. Brand foundations

### §0.1 Canonical moves

> **TEMPLATE NOTE:** Brand moves are named, repeatable visual decisions that are distinctive to your brand. They are the things a generic token-correct page would not do. `brandflow-brand-moves` requires every page to commit to 1–3 of these, and to explicitly withhold the rest. A page with zero moves reads as brand-silent.
>
> Name 1–3 moves to start. Adding more later is a big deal — moves are set strategically, not iteratively. If you can name zero, stop and answer "what is distinctive about how this brand looks?" before continuing; designing without moves produces generic output.
>
> Each move needs: name (kebab-case), one-line job, constraints (where it does and does not apply), and a precedent (which existing page shows this move working).

```
- <move-id>
  - Job: <what argumentative or emotional work this move does>
  - Constraints: <where it applies; where it must not>
  - Precedent: <page + specific location where this move is canonical>
```

**Your moves:**

<!-- Replace the block below with your real moves. Delete this comment when you have them. -->

- `TODO: move-1`
  - Job: TODO
  - Constraints: TODO
  - Precedent: TODO

### §0.2 Brand voice (optional)

> **TEMPLATE NOTE:** Not enforced by the BrandFlow skills, but useful to have next to the visual tokens. One paragraph on tone, one on vocabulary (words you use, words you don't), one on the named reader's first moment on the page.

<!-- Your voice notes here, or delete this section if you keep voice elsewhere. -->

---

## §1. Color

> **TEMPLATE NOTE:** Every `color`, `background`, `border-color`, and `fill` value in a design-tool mutation must reference a token defined here. `brandflow-tokens-first` blocks raw hex values.
>
> Start with the four sub-sections below. Add `§1.N` sub-sections as your palette demands (e.g. tile grounds, bar tracks, status colors) — `brandflow-tokens-first`'s property → section mapping points at "§1 Color" generically, so any sub-section works.

### §1.1 Neutrals

| Token        | Value       | Role                                              |
| ------------ | ----------- | ------------------------------------------------- |
| `canvas`     | `<hex>`     | Page background                                   |
| `surface`    | `<hex>`     | Card / panel / artifact background                |
| `border`     | `<hex>`     | Dividing rules, subtle strokes                    |
| `text`       | `<hex>`     | Display and heading color (often near-black)      |
| `text-body`  | `<hex>`     | Body copy color (often softer than `text`)        |
| `text-muted` | `<hex>`     | Captions, meta, timestamps                        |

### §1.2 Brand colors

| Token       | Value       | Role                                               |
| ----------- | ----------- | -------------------------------------------------- |
| `primary`   | `<hex>`     | The brand's dominant color; used on primary CTAs  |
| `accent`    | `<hex>`     | Accent color; used sparingly (see `brandflow-brand-moves` — the accent may itself be a move) |

### §1.3 Signals

> Used only to paint the element carrying the signal. Not decorative.

| Token     | Value       | Role                |
| --------- | ----------- | ------------------- |
| `success` | `<hex>`     | Positive state      |
| `warn`    | `<hex>`     | Caution state       |
| `error`   | `<hex>`     | Negative state      |
| `info`    | `<hex>`     | Informational state |

### §1.4 Extended palette (optional)

> **TEMPLATE NOTE:** If your brand uses tile grounds (coloured surfaces behind artifact panels), a chart palette, or other named color groups, add them here as §1.5, §1.6, etc.

<!-- Add or delete as needed. -->

---

## §2. Typography

> **TEMPLATE NOTE:** Every `font-family`, `font-weight`, `font-size`, `line-height`, `letter-spacing`, and type-paired `color` must reference one of the `type.*` roles below. `brandflow-tokens-first` blocks raw font specs.
>
> Keep the family list short — one sans, optionally one mono or serif. A third family is a red flag.

### §2.1 Families

| Token          | Value                   |
| -------------- | ----------------------- |
| `family.sans`  | `<your sans family>`    |
| `family.mono`  | `<your mono family>`    |

### §2.2 Type roles

> Each row is a complete type spec. Use the role name when styling, not the underlying values.

| Role               | Family        | Weight | Size / Line-height | Letter-spacing | Color        |
| ------------------ | ------------- | ------ | ------------------ | -------------- | ------------ |
| `type.display`     | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text`       |
| `type.heading`     | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text`       |
| `type.module-title`| `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text`       |
| `type.body-lead`   | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text-body`  |
| `type.body`        | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text-body`  |
| `type.meta-key`    | `family.mono` | `<wt>` | `<px/px>`          | `<em>`         | `text-muted` |
| `type.meta-value`  | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text`       |
| `type.caption`     | `family.sans` | `<wt>` | `<px/px>`          | `<em>`         | `text-muted` |

<!-- Add roles as your design requires (e.g. `type.pull-quote`, `type.eyebrow`, `type.cta-label`). Each new role requires a Changelog entry. -->

---

## §3. Surfaces, radii, shadow

> **TEMPLATE NOTE:** Every `border-radius`, `box-shadow`, and `border-width` must reference a token here. Prefer exactly one shadow — more is where products start to feel stitched together.

### §3.1 Radii

| Token       | Value     | Use                              |
| ----------- | --------- | -------------------------------- |
| `radius-sm` | `<px>`    | Small controls, input corners    |
| `radius-md` | `<px>`    | Cards, tiles, standard panels    |
| `radius-lg` | `<px>`    | Feature panels, hero surfaces    |
| `radius-full` | `9999px`| Pills, avatars, circular marks   |

### §3.2 Shadow

| Token      | Value                                      | Use                               |
| ---------- | ------------------------------------------ | --------------------------------- |
| `shadow-1` | `<box-shadow spec>`                        | Artifact lift — the one shadow    |

<!-- Add `shadow-2` only if you genuinely need a second. If you do, name its distinct role. -->

### §3.3 Border widths

| Token        | Value    | Use                             |
| ------------ | -------- | ------------------------------- |
| `stroke-thin` | `1px`   | Default rules and borders       |
| `stroke-bold` | `2px`   | Emphasis rules (use sparingly)  |

---

## §4. Spacing

> **TEMPLATE NOTE:** Every `padding`, `margin`, `gap`, and vertical rhythm value must match one of these tokens. Off-scale values are where layouts quietly drift.
>
> Pick a scale that matches your visual density. The scale below is a common starter; delete rows you won't use.

| Token      | Value  | Typical use                                  |
| ---------- | ------ | -------------------------------------------- |
| `space-1`  | `4px`  | Hairline adjustments, tight pairing          |
| `space-2`  | `8px`  | Icon-to-label gap                            |
| `space-3`  | `12px` | Inline group gaps                            |
| `space-4`  | `16px` | Standard control padding                     |
| `space-6`  | `24px` | Section padding, row gaps                    |
| `space-8`  | `32px` | Between related modules                      |
| `space-12` | `48px` | Between unrelated modules                    |
| `space-16` | `64px` | Between page sections                        |
| `space-20` | `80px` | Hero padding, major vertical rhythm          |
| `space-24` | `96px` | Page-level whitespace                        |

---

## §5. Component specs (registry)

> **TEMPLATE NOTE:** `brandflow-component-first` registers every component in `components.md`. §5 mirrors the geometric / token spec of each component (padding, corner radius, token usage) so specs can be cross-referenced from the style guide. Entries are added by `brandflow-component-first` as components get built. Start empty.

<!-- Entries appear here as components are added. Each entry: id, purpose one-liner, tokens referenced, variants. -->

<!-- §5.1 placeholder — delete once real entries exist -->

---

## Changelog

> Every token addition, role change, or move edit appends one line here. Date + one-line description.

- `YYYY-MM-DD` — Initial style guide created.
