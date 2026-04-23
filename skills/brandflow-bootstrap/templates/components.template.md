# Components — <your brand name>

> **Template.** Fill the registry as components get built on your design-tool's component library surface (e.g. the `00 — Components library` artboard in Paper, or the Components page in Figma).
>
> Every component has one entry here, in the format below. `brandflow-component-first` appends an entry (and a Changelog line) whenever it builds a new specimen. `brandflow-section-plan`'s `Reuse:` bullet draws component IDs from this file.

---

## How to read an entry

Each component has four fields:

- **Purpose** — one sentence on what the component is *for*. Job-to-be-done, not description.
- **Tokens used** — every `style-guide.md` token the component consumes. Keeps the component auditable.
- **Variants** — every documented variant (size, state, optional slot). Each variant has a one-line note.
- **Use / don't use** — when this component is appropriate and when it isn't. This is what prevents misuse by the next agent or teammate.

---

## Registry

> Empty to start. Components are added as `brandflow-component-first` builds them. The first few components typically appear within the first design session — do not pre-populate this file by guessing; let real usage drive what gets added.

<!--
Entry template (copy-paste for each new component):

### `<component-id>`

- **Purpose**: <one sentence — what job this component does>
- **Tokens used**: `<token-1>`, `<token-2>`, `<token-3>`
- **Variants**:
  - `<component-id> · default` — <one line>
  - `<component-id> · <variant-name>` — <one line>
- **Use**: <when this is the right component>
- **Don't use**: <when a different component should be used instead>
- **Library location**: <artboard name or Figma page + node name>
-->

---

## Changelog

> Every component addition or variant edit appends one line here. Date + one-line description.

- `YYYY-MM-DD` — Initial (empty) component registry created. Components will be appended as `brandflow-component-first` builds them.
