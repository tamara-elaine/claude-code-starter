# claude-code-starter

An opinionated starting kit for Claude Code: user-level CLAUDE.md template, project-level CLAUDE.md template, default settings.json, an example skill, and a changelog hook. Drop-in for new operators or new clients.

## What this gives you

| File | Purpose |
|---|---|
| `~/.claude/CLAUDE.md` | User-level standing rules — mission, tech defaults, tone, project locations |
| `~/.claude/settings.json` | Sensible permission allowlist + optional changelog hook |
| `~/.claude/skills/example-skill/` | Minimal skill showing the SKILL.md format |
| Project `CLAUDE.md` template | Repo-specific rules — stack, conventions, deploy, gotchas |
| `hooks/changelog-stop.sh` | Optional hook that logs every Claude turn to `CHANGELOG.md` |

## Install

One-liner:

```bash
curl -fsSL https://raw.githubusercontent.com/tamara-elaine/claude-code-starter/main/bootstrap.sh | bash
```

Or from a local checkout:

```bash
bash install.sh
```

The installer is **non-destructive**. It will not overwrite any file that already exists. Safe to run on an existing Claude Code setup.

## Use

1. Edit `~/.claude/CLAUDE.md` and replace the `[placeholders]` with your own mission, stack, projects, and tone preferences. This file loads into every Claude Code session, so the rules you put here are the rules Claude follows by default.

2. Drop a project-level `CLAUDE.md` into any repo:

```bash
cp ~/.claude-code-starter/templates/CLAUDE.md.project.example /your/repo/CLAUDE.md
```

The project file is layered on top of the user file when you run Claude Code inside that repo.

3. Build your own skills by copying `skills/example-skill/` as a starting point.

## Uninstall

```bash
bash ~/.claude-code-starter/uninstall.sh
```

Only removes files that have NOT been modified since install. Anything you customized stays put.

## Why this exists

Most Claude Code users skip the standing rules layer entirely and end up repeating themselves in every session. A 10-minute investment writing your CLAUDE.md once compounds across every conversation forever. This kit removes the blank-page friction.

If you run Claude Code as a real workspace, also consider [claude-resurrect](https://github.com/tamara-elaine/claude-resurrect) — it brings back your tmux tabs and Claude Code conversations after a crash or reboot.

## License

MIT
