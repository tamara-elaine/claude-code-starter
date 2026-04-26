#!/usr/bin/env bash
# claude-code-starter installer — non-destructive. Will not overwrite existing files.
# Copies templates to your ~/.claude/ directory if a target file does NOT exist.

set -e
PKG_DIR="$HOME/.claude-code-starter"
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR/skills"

copy_if_missing() {
  local src="$1" dest="$2"
  if [ -e "$dest" ]; then
    echo "  skip: $dest already exists (won't overwrite)"
    return 0
  fi
  cp "$src" "$dest"
  echo "  created: $dest"
}

echo "→ Installing user-level CLAUDE.md template..."
copy_if_missing "$PKG_DIR/templates/CLAUDE.md.user.example" "$CLAUDE_DIR/CLAUDE.md"

echo "→ Installing settings.json template..."
copy_if_missing "$PKG_DIR/templates/settings.json.example" "$CLAUDE_DIR/settings.json"

echo "→ Installing example skill..."
if [ -d "$CLAUDE_DIR/skills/example-skill" ]; then
  echo "  skip: $CLAUDE_DIR/skills/example-skill already exists"
else
  cp -R "$PKG_DIR/skills/example-skill" "$CLAUDE_DIR/skills/"
  echo "  created: $CLAUDE_DIR/skills/example-skill/"
fi

echo "→ Making hook executable..."
chmod +x "$PKG_DIR/hooks/changelog-stop.sh"

cat <<'EOF'

✓ claude-code-starter installed.

Next steps:

  1. Edit ~/.claude/CLAUDE.md and replace the [placeholders] with your own
     mission, tech stack, project locations, and tone preferences.

  2. (Optional) Drop a project-level CLAUDE.md into any repo:
     cp ~/.claude-code-starter/templates/CLAUDE.md.project.example /your/repo/CLAUDE.md

  3. (Optional) Wire the changelog hook by uncommenting the "hooks" block in
     ~/.claude/settings.json. The hook only writes if the current project
     has a CHANGELOG.md file.

  4. Build your own skills by copying skills/example-skill/ as a starting point.
     See https://docs.anthropic.com/en/docs/claude-code/skills for the spec.

To uninstall: bash ~/.claude-code-starter/uninstall.sh
EOF
