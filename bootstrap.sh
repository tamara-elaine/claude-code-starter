#!/usr/bin/env bash
# claude-code-starter bootstrap — for curl | bash installs.
set -e

REPO="${CLAUDE_CODE_STARTER_REPO:-https://github.com/tamara-elaine/claude-code-starter.git}"
DEST="$HOME/.claude-code-starter"

if [ -d "$DEST/.git" ]; then
  echo "→ Updating existing claude-code-starter checkout..."
  git -C "$DEST" pull --quiet --ff-only
elif [ -d "$DEST" ]; then
  echo "Error: $DEST exists and is not a git checkout." >&2
  echo "Move or remove it, then re-run this command." >&2
  exit 1
else
  echo "→ Cloning claude-code-starter to $DEST..."
  git clone --quiet "$REPO" "$DEST"
fi

bash "$DEST/install.sh"
