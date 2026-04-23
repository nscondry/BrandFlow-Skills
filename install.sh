#!/usr/bin/env bash
# BrandFlowSkillsPack v1 installer (Cursor / Claude)
# Usage:
#   ./install.sh              install into any detected destination(s)
#   ./install.sh --dry-run    show what would happen, don't copy
#   ./install.sh --force      overwrite existing skills

set -euo pipefail

DRY_RUN=0
FORCE=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    --force)   FORCE=1 ;;
    -h|--help)
      sed -n '2,6p' "$0"
      exit 0
      ;;
    *) echo "unknown flag: $arg" >&2; exit 2 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/skills"

if [ ! -d "$SRC" ]; then
  echo "error: can't find $SRC" >&2
  echo "(did you unzip the pack and cd into the BrandFlowSkillsPackV1 folder?)" >&2
  exit 1
fi

SKILLS=(brandflow-bootstrap brandflow-section-plan brandflow-brand-moves brandflow-tokens-first brandflow-component-first brandflow-site-screenshot)

# Detect destinations
CURSOR_DIR="$HOME/.cursor/skills"
CLAUDE_DIR="$HOME/.claude/skills"
DESTS=()
[ -d "$CURSOR_DIR" ] && DESTS+=("$CURSOR_DIR")
[ -d "$CLAUDE_DIR" ] && DESTS+=("$CLAUDE_DIR")

if [ ${#DESTS[@]} -eq 0 ]; then
  echo "No existing skills dir found at:"
  echo "  $CURSOR_DIR"
  echo "  $CLAUDE_DIR"
  echo
  printf "Create one? [c]ursor / c[l]aude / [b]oth / [s]kip: "
  read -r choice
  case "$choice" in
    c|C) DESTS=("$CURSOR_DIR"); [ $DRY_RUN -eq 0 ] && mkdir -p "$CURSOR_DIR" ;;
    l|L) DESTS=("$CLAUDE_DIR"); [ $DRY_RUN -eq 0 ] && mkdir -p "$CLAUDE_DIR" ;;
    b|B) DESTS=("$CURSOR_DIR" "$CLAUDE_DIR"); [ $DRY_RUN -eq 0 ] && mkdir -p "$CURSOR_DIR" "$CLAUDE_DIR" ;;
    *) echo "aborted."; exit 0 ;;
  esac
fi

echo "Installing BrandFlowSkillsPack v1"
[ $DRY_RUN -eq 1 ] && echo "(dry run — no files will be written)"
echo

installed=0
skipped=0
for dest in "${DESTS[@]}"; do
  echo "destination: $dest"
  for skill in "${SKILLS[@]}"; do
    target="$dest/$skill"
    if [ -e "$target" ] && [ $FORCE -eq 0 ]; then
      echo "  skip   $skill (already exists — rerun with --force to overwrite, or: diff -r $SRC/$skill $target)"
      skipped=$((skipped + 1))
      continue
    fi
    if [ $DRY_RUN -eq 1 ]; then
      echo "  would install  $skill"
    else
      rm -rf "$target"
      cp -R "$SRC/$skill" "$target"
      echo "  installed      $skill"
    fi
    installed=$((installed + 1))
  done
  echo
done

echo "Done. installed: $installed, skipped: $skipped"
echo
echo "Next steps:"
echo "  - Restart your agent (or start a new chat) so the skills get picked up."
echo "  - In your repo, ask: \"bootstrap BrandFlow for this project\"."
echo "    The brandflow-bootstrap skill will walk you through setting up"
echo "    style-guide.md and components.md from whatever source you have"
echo "    (Figma MCP, Figma Variables export, brand book PDF, live site,"
echo "    or from scratch)."
echo "  - For ChatGPT, paste chatgpt-system-prompt.md into a Custom GPT or Project."
