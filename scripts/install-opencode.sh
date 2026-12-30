#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/papermango/qstack.git"
SKILLS_DIR="${OPENCODE_SKILLS_DIR:-$HOME/.config/opencode/skills}"
COMMANDS_DIR="${OPENCODE_COMMANDS_DIR:-$HOME/.config/opencode/commands}"
TARGET_DIR="$SKILLS_DIR/qstack"
COMMAND_FILE="$COMMANDS_DIR/agent-q.md"

fail() {
  echo "$*" >&2
  exit 1
}

if [[ ! -d "$HOME" ]]; then
  echo "Cannot resolve home directory." >&2
  exit 1
fi

[[ ! -L "$TARGET_DIR" ]] || fail "QStack target is a symlink: $TARGET_DIR"
[[ ! -L "$COMMAND_FILE" ]] || fail "QStack command is a symlink: $COMMAND_FILE"
if [[ -e "$COMMAND_FILE" && ! -f "$COMMAND_FILE" ]]; then
  fail "QStack command is not a regular file: $COMMAND_FILE"
fi

if [[ -d "$TARGET_DIR/.git" ]]; then
  origin=$(git -C "$TARGET_DIR" remote get-url origin)
  case "$origin" in
    "$REPO_URL"|https://github.com/papermango/qstack|git@github.com:papermango/qstack.git|ssh://git@github.com/papermango/qstack.git) ;;
    *) fail "QStack origin is unexpected: $origin" ;;
  esac
  [[ -z "$(git -C "$TARGET_DIR" status --porcelain --untracked-files=all)" ]] ||
    fail "QStack has local changes. Preserve them before updating: $TARGET_DIR"
  [[ "$(git -C "$TARGET_DIR" symbolic-ref --quiet --short HEAD)" == main ]] ||
    fail "QStack must be on main before updating: $TARGET_DIR"
  if [[ -f "$COMMAND_FILE" ]] && ! cmp -s "$COMMAND_FILE" "$TARGET_DIR/commands/agent-q.md"; then
    fail "Installed QStack command differs from the clone. Preserve it before updating: $COMMAND_FILE"
  fi
  echo "Updating QStack..."
  git -C "$TARGET_DIR" fetch origin refs/heads/main:refs/remotes/origin/main
  [[ -z "$(git -C "$TARGET_DIR" rev-list HEAD --not origin/main)" ]] ||
    fail "QStack has local-only commits. Preserve them before updating: $TARGET_DIR"
  git -C "$TARGET_DIR" merge --ff-only origin/main
elif [[ -e "$TARGET_DIR" ]]; then
  fail "QStack target exists, but it is not a git clone: $TARGET_DIR"
else
  [[ ! -e "$COMMAND_FILE" ]] ||
    fail "QStack command already exists. Preserve it before installing: $COMMAND_FILE"
  echo "Installing QStack..."
  mkdir -p "$SKILLS_DIR"
  git clone --branch main "$REPO_URL" "$TARGET_DIR"
fi

mkdir -p "$COMMANDS_DIR"
cp "$TARGET_DIR/commands/agent-q.md" "$COMMAND_FILE"

echo "Installed QStack:"
echo "  Skills:   $TARGET_DIR"
echo "  Command:  $COMMANDS_DIR/agent-q.md"
echo "Restart OpenCode, then use @qstack or /agent-q."
