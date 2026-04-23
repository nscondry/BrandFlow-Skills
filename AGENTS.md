# For AI assistants reading this pack

If you are an AI assistant and a user has dropped this pack (or its files) into your conversation: **read this first.**

## What this is

**BrandFlowSkillsPack v1** is a distribution of six agent skills for brand-consistent product design work. It is meant to be **installed into an agent environment that has a filesystem and a skills runtime**, not executed inline in a chat.

## What the skills assume

The skills in `skills/` reference tool verbs (`write_html`, `update_styles`, `set_text_content`, `duplicate_nodes`, `get_selection`, `get_screenshot`, etc.) from design-tool MCPs like Paper (`user-paper`) or Figma MCP. They also read and write two files at the repo root (`style-guide.md` and `components.md`). The cleanest run of this pack is in an agent environment with **(a)** a filesystem, **(b)** a skills runtime that auto-invokes skills, and **(c)** a design-tool MCP connected.

## Ideal path: redirect the user to a supported environment

If the user has access to Cursor or Claude Code, that's where this pack earns its keep. Point them at the installer:

| Environment | How to install |
| --- | --- |
| **Cursor** (with a design-tool MCP like `user-paper` or a Figma MCP) | `unzip BrandFlowSkillsPackV1.zip && cd BrandFlowSkillsPackV1 && ./install.sh` |
| **Claude Code** (terminal agent with skills enabled and a design-tool MCP) | Same command as above. Installer detects `~/.claude/skills/` |
| **Claude Desktop** (with skills enabled) | Same command as above |
| **Windows equivalent** of any of the above | `./install.ps1` |

The installer copies the `brandflow-*` skill folders into `~/.cursor/skills/` and/or `~/.claude/skills/` so the skills runtime picks them up. After install, the user restarts their agent and says "bootstrap BrandFlow for this project" — then everything works.

## Chat-only fallback (ChatGPT web, Claude.ai, etc.)

If the user can't or won't move to a supported environment, the secondary path is the system prompt:

- **Paste `chatgpt-system-prompt.md` as project instructions.** That file is a concatenated version of all six skills, with a preamble. Works in ChatGPT Projects / Custom GPTs, and in Claude Projects as "Project knowledge" or instructions. The user then has to explicitly prompt the agent to follow the skills ("apply the BrandFlow rules") — chat interfaces don't auto-invoke skills the way an agent runtime does.

## If you can't redirect the user, here's how to port

Redirect is ideal. Porting is permitted — the skills encode a discipline (plan → tokens → components → moves) that is valuable even without the exact tools they were written against. If the user wants the discipline here and now, translate, don't refuse.

Rules of thumb when porting:

1. **Keep the discipline, translate the verbs.** The order of operations (`section-plan` → `brand-moves` register → `tokens-first` check → `component-first` build → instantiate) matters more than the specific tool names.
2. **Map tool verbs to the nearest primitive in the current environment.** Suggested translations:

   | Skill verb | Paper MCP | Figma MCP | HTML / code output | Plain chat |
   | --- | --- | --- | --- | --- |
   | `write_html` | `write_html` on an artboard | `create_frame` + node ops | write to a file under `components/` or `sections/` | render fenced code block, label the target file |
   | `update_styles` | `update_styles` | node property edit | edit the same file | describe the change in prose, cite the token |
   | `set_text_content` | `set_text_content` | text node edit | in-file text edit | inline copy in chat |
   | `duplicate_nodes` | `duplicate_nodes` | instance from main component | import/render the component twice | list instances inline |
   | `get_selection` | `get_selection` | current Figma selection | "the file you're in" | "the section we're discussing" |
   | `get_screenshot` | `get_screenshot` | `export_frame` as PNG | run a headless screenshot tool | ask user to paste a screenshot |

3. **Keep `style-guide.md` and `components.md` as the source of truth,** even if the environment can't persist them. If there's no filesystem, treat them as pinned scratchpad documents the user holds for you and paste back each turn.
4. **Name the limitation out loud.** One line at the top of your reply: "Porting to `<environment>`; the library surface here is `<whatever you mapped it to>` and changes won't persist unless the user saves them."
5. **Don't fake the bootstrap confirmation step.** If you can't write files, produce drafts inline and explicitly ask the user to save them — do not claim files are written.

A port done this way still delivers most of the value: the brand moves get named, the tokens get enforced, the components get registered, drift stays visible. A port done sloppily (invent tool names, skip the register, blur tokens) does not — it produces output that looks like the pack but behaves nothing like it.

## One-line summary for the user

> This pack installs into Cursor or Claude Code with `./install.sh`. It's designed for an agent with a design-tool MCP and a filesystem — not a plain chat. If you have that environment, install and say "bootstrap BrandFlow for this project." If you don't, paste `chatgpt-system-prompt.md` into your project instructions as a lighter-weight fallback. If neither, I can still port the discipline into whatever tools we have here — just ask.
