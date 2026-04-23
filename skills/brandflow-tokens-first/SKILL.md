---
name: brandflow-tokens-first
description: Enforce that every color, font size, line-height, letter-spacing, radius, shadow, and spacing value used in a design-tool mutation maps to a token defined in the project's style-guide.md. Use whenever calling write_html, update_styles, set_text_content (with styled markup), or any equivalent mutation in Paper, Figma-MCP, or another design tool. Tokens are the few, fixed primitives that let components be abundant — keep the token set small. If a genuinely new token is needed, propose the addition, update style-guide.md on confirmation, then continue designing.
---

# brandflow-tokens-first

Primitives are strict on purpose. A small, fixed set of colors, type roles, spacing stops, radii, and shadows — that small vocabulary is the thing that makes anything built on top of it feel like the same product. **Tokens are few. Components are many.** This skill protects the first half of that trade.

If tokens start sprawling, the value of the system collapses and components stop composing. So: components should grow freely (see `brandflow-component-first`); tokens should grow rarely, and only when the need is real.

Pairs with `brandflow-section-plan` (runs before this one) and `brandflow-component-first` (runs in parallel — components consume tokens, never invent values).

## When this fires

Any design-tool mutation that sets visual values:
- `write_html` with inline styles
- `update_styles`
- `set_text_content` with styled markup
- `create_artboard` / `create_frame` when choosing a background color
- Any Figma-MCP or Paper-MCP call that writes a color, size, spacing, radius, or shadow

## Workflow

### 1. Load the style guide

Before the first design-tool mutation in a session, read `style-guide.md` at the repo root (next to `components.md`). Keep the token tables in working memory for the rest of the session.

If `style-guide.md` is not present in the workspace, **stop** and run `brandflow-bootstrap`. Do not proceed on guesses or invent values.

### 2. Map every value to a token

Every value in the list below must be a token defined in the guide. No raw values pass through on first write.

| CSS property | Token source in style-guide.md |
| --- | --- |
| `color`, `background`, `background-color`, `border-color`, `fill` | §1 Color |
| `font-family`, `font-weight`, `font-size`, `line-height`, `letter-spacing`, and the `color` paired with type | §2 Typography — use the whole `type.*` row for the role you are styling |
| `border-radius`, `box-shadow`, `border-width`, the composition of surface + fill | §3 Surfaces, radii, shadow |
| `padding`, `margin`, `gap`, vertical rhythm between groups | §4 Spacing |

Inline literal hex and raw px values are fine **only** when they match a token exactly. If a value is right but does not appear in a token, name it in the guide before using it.

Tokens are referenced by **role name**, not by literal value. Example: use the token named for the page background, not a hex code that happens to match it. When the literal value changes in the future, the token role stays correct.

### 3. If a needed primitive truly doesn't exist, add it

Most of the time, the token you want already exists — scan first, propose second. But when a design genuinely needs a primitive the guide doesn't cover, adding one is normal, not an emergency. Keep the bar at "would another page need this too?"

1. Pause the design-tool mutation.
2. In chat, post:
   > **New token proposed — `<token-id>`**
   > - Section: `<§ in style-guide.md>`
   > - Value: `<hex or size>`
   > - Role: `<one-line purpose>`
   > - Why an existing token doesn't cover it: `<one line>`
3. Wait for a quick confirmation. This is the one gate in the whole workflow — because tokens are permanent, adding one deserves a beat.
4. On confirmation, edit `style-guide.md` to add the token and append a line to the `## Changelog` at the bottom.
5. Continue the mutation using the new token.

Do not rationalize a raw value as "temporary." There are no temporary tokens — raw values added once are the ones that survive.

### 4. Review after mutation

After each meaningful group of mutations:

- Screenshot the affected node.
- Scan the specimen against the tokens: does every color, size, and spacing match a token row?
- If a value slipped in off-scale, fix it before moving on. Do not let off-scale values accumulate.

## Where strictness lives vs. where freedom lives

- **Strict here (tokens).** The palette, the type scale, the spacing ruler, the one or two shadows. Small on purpose. Additions require the proposal flow above.
- **Free next door (components).** Any composition of those tokens into a reusable element. Add, vary, and remix components as often as pages demand. See `brandflow-component-first`.

An agent who understands this asymmetry can move fast without creating drift.

## Common mistakes

- Using a hex that happens to match the page background instead of the named token for "page surface." The literal may change; the role should not.
- Setting body text to pure black when the guide defines a softer text floor. Use the role, not the color you're used to.
- Off-scale spacing (`20px`, `36px`) when the guide's scale does not include those values. Pick the nearest token or propose a new one — do not split the difference.
- Adding a shadow other than what §3 defines. Extra shadows are how products start looking like five products glued together.
- Using a signal color (success / warning / error) decoratively. Signals only paint the element that carries the signal.
- Introducing a third font family when the guide defines one or two. Quietly adding a "display" face is how brands fall apart.

## Example flow

**Request:** a pull-quote moment in an FAQ intro, proposed at 24 px with a muted color.

Check the guide:
- Is 24 px a size in §2? If no, you cannot use it yet.
- Is there a `type.*` role for pull-quotes? If no, you cannot assign one yet.
- Would another page use a pull-quote role? Almost certainly yes — pull-quote is evergreen.

Pause. Propose `type.pull-quote` as a new §2 row with size, line-height, weight, and body color. On confirmation, update `style-guide.md` §2 and the Changelog, then design the quote using the new role.

If the FAQ also needs a new component to host the pull-quote, that component is created freely under `brandflow-component-first` — no extra approval needed there.
