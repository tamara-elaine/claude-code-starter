#!/usr/bin/env bash
# Removes ONLY files that were added by claude-code-starter and that have
# not been modified since install. Will refuse to delete anything you've
# customized, to protect your work.

set -e
PKG_DIR="$HOME/.claude-code-starter"
CLAUDE_DIR="$HOME/.claude"

remove_if_unchanged() {
  local installed="$1" original="$2"
  if [ ! -e "$installed" ]; then
    echo "  skip: $installed not present"
    return 0
  fi
  if ! cmp -s "$installed" "$original"; then
    echo "  KEEP: $installed differs from the original template (you customized it). Not touching."
    return 0
  fi
  rm "$installed"
  echo "  removed: $installed"
}

echo "→ Removing untouched files..."
remove_if_unchanged "$CLAUDE_DIR/CLAUDE.md" "$PKG_DIR/templates/CLAUDE.md.user.example"
remove_if_unchanged "$CLAUDE_DIR/settings.json" "$PKG_DIR/templates/settings.json.example"

if [ -d "$CLAUDE_DIR/skills/example-skill" ]; then
  if cmp -s "$CLAUDE_DIR/skills/example-skill/SKILL.md" "$PKG_DIR/skills/example-skill/SKILL.md"; then
    rm -rf "$CLAUDE_DIR/skills/example-skill"
    echo "  removed: $CLAUDE_DIR/skills/example-skill/"
  else
    echo "  KEEP: $CLAUDE_DIR/skills/example-skill/SKILL.md was customized. Not touching."
  fi
fi

echo ""
echo "✓ claude-code-starter uninstalled."
echo "  Package files at $PKG_DIR left in place. Run 'rm -rf $PKG_DIR' to fully remove."
