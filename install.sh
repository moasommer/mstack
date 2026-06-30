#!/usr/bin/env bash
# Install mstack.
#   - skills  -> ~/.claude/skills/        (so Claude Code can find them)
#   - engine  -> ~/.mstack/               (shared files + helper scripts)
#   - home    -> a personal folder you choose, housing all your projects
#
# Usage:
#   ./install.sh                 interactive (prompts for the personal folder)
#   ./install.sh --home <path>   non-interactive, set the personal folder
#   MSTACK_HOME=<path> ./install.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DST="$HOME/.claude/skills"
ENGINE_DST="$HOME/.mstack"

# --- resolve the personal folder ---------------------------------------------
DEFAULT_HOME="${MSTACK_HOME:-$HOME/mstack}"
HOME_DIR=""
if [ "${1:-}" = "--home" ] && [ -n "${2:-}" ]; then
  HOME_DIR="$2"
elif [ -t 0 ]; then
  printf "Where should mstack keep your projects? [%s]: " "$DEFAULT_HOME"
  read -r REPLY_HOME || true
  HOME_DIR="${REPLY_HOME:-$DEFAULT_HOME}"
else
  HOME_DIR="$DEFAULT_HOME"
fi
HOME_DIR="${HOME_DIR/#\~/$HOME}"

# --- install skills and engine ------------------------------------------------
mkdir -p "$SKILLS_DST" "$ENGINE_DST"
echo "Installing skills -> $SKILLS_DST"
cp -R "$HERE/skills/." "$SKILLS_DST/"
echo "Installing engine -> $ENGINE_DST"
cp -R "$HERE/shared" "$ENGINE_DST/"
cp -R "$HERE/bin" "$ENGINE_DST/"
chmod +x "$ENGINE_DST/bin/"* || true

# --- set up the personal folder ----------------------------------------------
"$ENGINE_DST/bin/mstack-brain" init-home "$HOME_DIR"

cat <<EOF

Done.

Your projects live in: $HOME_DIR
  projects/    one folder per project (the project brain)
  strategy/    drop an optional lab/centre strategy doc here (.md or .txt best)

Optional: add the helpers to your PATH (in ~/.zshrc):
  export PATH="\$HOME/.mstack/bin:\$PATH"

Quick start:
  1. Open Claude Code anywhere:           claude
  2. Brainstorm or start a project, e.g.: "brainstorm a few project ideas"
                                    or:    "help me frame my research question"
  3. Manage projects directly if you like:
       ~/.mstack/bin/mstack-brain new "My project"
       ~/.mstack/bin/mstack-brain list
       ~/.mstack/bin/mstack-brain use <slug>
EOF
