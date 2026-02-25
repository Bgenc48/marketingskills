#!/bin/bash
# Install all marketing skills into Claude Code's skills directory

SKILLS_DIR="$(cd "$(dirname "$0")/skills" && pwd)"
CLAUDE_SKILLS_DIR="${HOME}/.claude/skills"

mkdir -p "$CLAUDE_SKILLS_DIR"

for skill_dir in "$SKILLS_DIR"/*/; do
  skill_name=$(basename "$skill_dir")
  target="$CLAUDE_SKILLS_DIR/$skill_name"
  if [ -L "$target" ] || [ -d "$target" ]; then
    echo "Skipping $skill_name (already exists)"
  else
    ln -s "$skill_dir" "$target"
    echo "Installed: $skill_name"
  fi
done

echo "Done. $(ls "$CLAUDE_SKILLS_DIR" | wc -l) skills available in $CLAUDE_SKILLS_DIR"
