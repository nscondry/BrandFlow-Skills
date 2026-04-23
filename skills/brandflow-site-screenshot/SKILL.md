---
name: brandflow-site-screenshot
description: >-
  Capture full-page screenshots and extract brand tokens (colors, fonts, type
  scale) from any public website for brand, design, or competitive-reference
  work. Use when the user asks to look at, screenshot, capture, audit, scrape,
  or pull brand / design / styling from a URL, or when the agent needs to see
  a site rather than guess at its appearance.
---

# brandflow-site-screenshot

Agents hallucinate when describing sites from raw HTML. This skill produces real PNGs the agent can `Read` as images, plus a JSON file of computed typography and color tokens extracted from the live DOM.

Used in two contexts in the BrandFlow pack:
1. Live-site bootstrap — `brandflow-bootstrap` Path 4 uses this skill to draft an initial `style-guide.md` from an existing brand.
2. Competitive or reference research — capture any public site to ground a design conversation in real pixels.

## Quick start

```bash
SKILL=~/.cursor/skills/brandflow-site-screenshot   # or ~/.claude/skills/brandflow-site-screenshot
"$SKILL/scripts/install.sh"                        # one-time, ~150MB chromium
"$SKILL/scripts/capture.sh"        https://stripe.com ./captures
"$SKILL/scripts/extract_tokens.sh" https://stripe.com ./captures/stripe.tokens.json
```

Then `Read` each PNG in `./captures/` (the Read tool accepts PNG) and read `stripe.tokens.json` for numerical truth.

## What you get

`capture.sh URL [OUT_DIR]` writes five retina PNGs per URL:

| File suffix              | Viewport          | Mode      |
| ------------------------ | ----------------- | --------- |
| `__desktop_full.png`     | 1440 wide         | full page |
| `__tablet_full.png`      | 768 wide          | full page |
| `__mobile_full.png`      | 390 wide          | full page |
| `__desktop_hero.png`     | 1440 × 900        | viewport  |
| `__mobile_hero.png`      | 390 × 844         | viewport  |

`extract_tokens.sh URL [OUT_FILE]` runs JS in the page and emits JSON with:

- `backgroundColors`, `textColors` — sorted by painted area (heaviest = brand)
- `fontFamilies`, `fontSizes`, `fontWeights` — same ranking
- `headings` — h1–h4 samples with computed font, size, weight, line-height
- `cssCustomProperties` — every `--var` defined on `:root`
- `logoSrc`, `favicon`, `ogImage`, `description` — quick brand asset pointers

## Workflow

1. **Capture first, describe second.** Always run both scripts before writing any prose about a site's brand. Do not infer colors or fonts from HTML.
2. **Read the PNGs.** Use the `Read` tool on each generated `.png` so the visual content enters the context.
3. **Cite tokens, not vibes.** When stating "their primary blue is X" or "their display font is Y", quote the value from the tokens JSON.
4. **Re-capture on dynamic sites.** If the page has cookie banners or animations, pass `WAIT_MS=4000` to `capture.sh` for a longer settle.

## Notes & gotchas

- Public, non-auth pages only. For sites behind login, use shot-scraper's `auth` flow — out of scope for this skill.
- Some sites block headless Chromium (Cloudflare, Akamai). If a capture is blank or shows a challenge page, surface that explicitly to the user rather than fabricating content.
- The tokens JSON ranks by painted area, so `rgba(0,0,0,0)` and `transparent` are filtered out, but a giant white background may still dominate. Cross-reference `cssCustomProperties` for the brand-defined palette when present.
- All captures are retina (2× DPR). File sizes are larger but type and small UI elements stay legible.
- Ranking by painted area gives **numerical truth** but not semantic names — it can tell you the brand's dominant colors without telling you which is primary vs accent. For that, cross-reference the site's `cssCustomProperties` or ask the user.
