#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/papermango/qstack.git"
SKILLS_DIR="${OPENCODE_SKILLS_DIR:-$HOME/.config/opencode/skills}"
COMMANDS_DIR="${OPENCODE_COMMANDS_DIR:-$HOME/.config/opencode/commands}"
TARGET_DIR="$SKILLS_DIR/qstack"

if [[ ! -d "$HOME" ]]; then
  echo "Cannot resolve home directory." >&2
  exit 1
fi

mkdir -p "$SKILLS_DIR" "$COMMANDS_DIR"

if [[ -d "$TARGET_DIR/.git" ]]; then
  echo "Updating QStack..."
  git -C "$TARGET_DIR" fetch --depth 1 origin main
  git -C "$TARGET_DIR" reset --hard origin/main
elif [[ -e "$TARGET_DIR" ]]; then
  echo "QStack target exists, but it is not a git clone: $TARGET_DIR" >&2
  exit 1
else
  echo "Installing QStack..."
  git clone --depth 1 "$REPO_URL" "$TARGET_DIR"
fi

cp "$TARGET_DIR/commands/agent-q.md" "$COMMANDS_DIR/agent-q.md"

echo "Installed QStack:"
echo "  Skills:   $TARGET_DIR"
echo "  Command:  $COMMANDS_DIR/agent-q.md"
echo "Restart OpenCode, then use @qstack or /agent-q."
