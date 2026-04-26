#!/usr/bin/env bash
# changelog-stop.sh — runs at the end of each Claude Code turn (Stop event).
# Appends a one-line entry to a project-local CHANGELOG.md so you have a
# durable record of what Claude did, separate from the conversation history.
#
# Wire it via your settings.json hooks block:
#   {"Stop": [{"hooks": [{"type": "command", "command": "$HOME/.claude-code-starter/hooks/changelog-stop.sh"}]}]}
#
# Hook payload arrives on stdin as JSON. We read the cwd field and append
# to ${cwd}/CHANGELOG.md. If you'd rather log somewhere central, edit LOG_PATH.

set -u
PAYLOAD=$(cat)

# Extract cwd from the hook payload (Claude Code passes it on stdin).
CWD=$(/usr/bin/python3 -c "import json,sys; print(json.loads(sys.argv[1]).get('cwd', '.'))" "$PAYLOAD" 2>/dev/null || echo ".")
LOG_PATH="$CWD/CHANGELOG.md"

# Skip silently if the project doesn't have a CHANGELOG.md and we don't want
# to clutter every directory we touch. Comment out this guard if you want it
# to auto-create.
[ ! -f "$LOG_PATH" ] && exit 0

TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
echo "- [$TIMESTAMP] Claude Code turn completed in $CWD" >> "$LOG_PATH"
exit 0
