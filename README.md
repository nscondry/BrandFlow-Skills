# BrandFlowSkillsPack v1

A small, sharable bundle of 6 agent skills that make AI coding assistants
actually good at brand-consistent product design work. Drop the folder into
your Cursor / Claude workspace, run the bootstrap skill once, and your
agent will plan pages, enforce tokens, grow a component library, name its
brand moves, and screenshot real websites instead of hallucinating them.

> **Where this works:** this pack is built for **agent environments with
> a filesystem and a skills runtime** — Cursor, Claude Code, Claude Desktop
> with skills enabled — plus a design-tool MCP (Paper's `user-paper`, a
> Figma MCP, or equivalent). It is **not** designed to run inline in a
> chat interface (Claude.ai web chat, ChatGPT web, etc.) — those have no
> filesystem, no skills auto-invocation, and no design-tool verbs, so
> the triggers in these skills can't fire as intended. See
> [`AGENTS.md`](AGENTS.md) if you're an AI assistant reading this pack.
>
> For a lightweight chat-only fallback, paste
> [`chatgpt-system-prompt.md`](chatgpt-system-prompt.md) into a ChatGPT
> Project or Claude Project as instructions.

---

## Install (60 seconds)

### Cursor or Claude Code

```bash
unzip BrandFlowSkillsPackV1.zip
cd BrandFlowSkillsPackV1
./install.sh
```

Detects `~/.cursor/skills/` and `~/.claude/skills/`; copies the
`brandflow-*` skills into whichever exists. Existing skills of the same
name are **not** overwritten — rerun with `--force` to overwrite.

### Windows

```powershell
Expand-Archive BrandFlowSkillsPackV1.zip
cd BrandFlowSkillsPackV1
./install.ps1
```

### ChatGPT

No native Skills system, so we ship
[`chatgpt-system-prompt.md`](chatgpt-system-prompt.md) — a single
concatenated markdown doc with all 6 skill bodies. Two ways to use it:

1. **Custom GPT** — Create a new GPT, paste the whole file into *Instructions*.
2. **Project** — Create a ChatGPT Project, paste into *Project instructions*.

Caveat: the `brandflow-site-screenshot` shell scripts cannot run inside
ChatGPT. The skill text is still useful as a discipline reminder
("capture first, describe second; cite tokens, not vibes"), but to
actually capture pixels you need Cursor / Claude / a terminal.

---

## First use: run the bootstrap

After installing, open a new chat in your project and say:

> **"Bootstrap BrandFlow for this project."**

The `brandflow-bootstrap` skill will take over. It asks which source you
have — Figma MCP, Figma Variables export, brand book PDF, live site, or
nothing — and walks you through producing the two prerequisite files:

- `style-guide.md` — your tokens (colors, type, spacing, radii, shadow) and your canonical brand moves
- `components.md` — your component registry

After that, the other five skills fire automatically when you design.

### The 5 bootstrap paths (most → least fidelity)

| Path | Source | Why |
| --- | --- | --- |
| 1 | **Figma file + Figma MCP** (e.g. `user-figma`) | Best. Semantic names, text styles, variables, and components all come through structured. |
| 2 | **Figma Variables JSON export** (`Libraries → Variables → ⋯ → Export`) | Strong for tokens; components handled separately from screenshots. |
| 3 | **Brand book PDF / design doc** | Works. Token extraction is partial; expect TODOs the user resolves. |
| 4 | **Live website URL** | Uses `brandflow-site-screenshot` to pull real pixels + numerical tokens. Gives truth but not semantic names. |
| 5 | **Nothing (from scratch)** | 5 questions, 5 minutes. Produces a minimum-viable style guide you iterate on. |

Hybrid (Figma + live site) is the best real-world setup — run the Figma
path for semantic names, then run the site-screenshot path to diff
against the live site. Differences are useful findings.

---

## What's inside

### The bootstrap skill

| Skill | What it does |
| --- | --- |
| **brandflow-bootstrap** | Detects missing `style-guide.md` / `components.md` at the repo root and walks the user through one of five import paths to produce them. Ships with two generic templates (`templates/style-guide.template.md`, `templates/components.template.md`) that the skill fills in. Run this once per project. |

### The four design-loop skills (work together)

These fire automatically after bootstrap is complete. They assume
`style-guide.md` and `components.md` exist at the repo root and that
you're designing in a design tool with an agent interface (Paper MCP,
Figma via MCP, or equivalent).

| Skill | When it fires | What it enforces |
| --- | --- | --- |
| **brandflow-section-plan** | Any request to design or update a page or section | A 5-bullet plan (Context, Audience, Goal, Bridge, Reuse) before any mutation call. Prevents jumping to `write_html` without naming what the section is for. |
| **brandflow-brand-moves** | Same trigger as `section-plan`, at page-plan time | A **Register** bullet naming 1–3 brand moves this page deploys, with explicit *withheld* entries for moves you're not using. Prevents "re-typeset the lo-fi" brand-silent output. Requires §0.1 Canonical moves in your style guide. |
| **brandflow-tokens-first** | Any `write_html`, `update_styles`, or equivalent mutation | Every color / size / spacing / shadow value must reference a token in `style-guide.md`. New tokens allowed via a one-line proposal. |
| **brandflow-component-first** | A plan lists a `NEW:` component, or you're about to write a repeatable element inline | Components are built on the component library surface first and registered in `components.md`. No approval gate — just register. |

**How they pair:** `section-plan` + `brand-moves` run together at plan time. `tokens-first` + `component-first` run together at mutation time. **Tokens are strict; components are abundant.** That asymmetry is the whole system.

### The standalone skill

| Skill | What it does |
| --- | --- |
| **brandflow-site-screenshot** | Captures full-page retina PNGs (desktop / tablet / mobile) of any public URL using [shot-scraper](https://github.com/simonw/shot-scraper), and extracts a JSON of computed brand tokens (colors ranked by painted area, font families, type scale, CSS custom properties). Used by `brandflow-bootstrap` Path 4 and for competitive / reference research. |

Ships with shell scripts in `skills/brandflow-site-screenshot/scripts/`:
`install.sh` (one-time chromium install), `capture.sh`, `extract_tokens.sh`, `extract_tokens.js`.

---

## Prerequisites

**For the design-loop skills to do anything useful, your project needs:**

- A design tool with an agent interface — [Paper](https://paper.design) (`user-paper` MCP), Figma with a Figma MCP, or equivalent.
- `style-guide.md` and `components.md` at your repo root. Produced by `brandflow-bootstrap` on first run.
- Optionally, a §0.1 Canonical moves section in `style-guide.md` — without it, `brandflow-brand-moves` will stall (which is correct — a brand without moves is a brand designing in a vacuum).

**For brandflow-site-screenshot:**

- Node.js (v18+) and `npx` available on PATH.
- First run: `skills/brandflow-site-screenshot/scripts/install.sh` installs shot-scraper + a ~150 MB headless Chromium.

---

## Uninstall

The installer only copies files. To remove:

```bash
rm -rf ~/.cursor/skills/brandflow-*
rm -rf ~/.claude/skills/brandflow-*
```

Your `style-guide.md` and `components.md` stay in your repo — they're yours.

---

## Namespace note

All skills in this pack use the `brandflow-*` prefix to avoid colliding with any existing skills of the same shape you may already have in your own workspace. If you have your own project-specific versions of similar skills under a different name, the two sets coexist without conflict.
