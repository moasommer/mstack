#!/usr/bin/env bash
# Uninstall mstack. Removes the skills and the engine. Your projects are kept.
set -euo pipefail

SKILLS_DST="$HOME/.claude/skills"
ENGINE_DST="$HOME/.mstack"

echo "Removing mstack skills from $SKILLS_DST"
for d in "$SKILLS_DST"/mstack-*; do
  [ -d "$d" ] && rm -rf "$d"
done

HOME_DIR=""
[ -f "$ENGINE_DST/config" ] && HOME_DIR=$(grep -E '^home=' "$ENGINE_DST/config" | head -1 | cut -d= -f2- || true)

echo "Removing engine at $ENGINE_DST"
rm -rf "$ENGINE_DST"

echo
echo "Done. Your projects were NOT deleted."
[ -n "$HOME_DIR" ] && echo "They remain in: $HOME_DIR"
echo "Delete that folder yourself if you also want to remove your projects."
