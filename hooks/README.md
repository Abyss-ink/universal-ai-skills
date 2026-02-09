# Claude Code Hooks

Ready-to-use hook scripts for Claude Code workflow automation. These hooks are configured in `~/.claude/settings.json` (user-level) or `.claude/settings.json` (project-level).

## Available Hooks

| Hook                                                       | Event                      | Purpose                                                |
| ---------------------------------------------------------- | -------------------------- | ------------------------------------------------------ |
| [auto-approve-reads.sh](./auto-approve-reads.sh)           | `PreToolUse`               | Skip approval dialogs for Read/Glob/Grep               |
| [post-compaction-context.sh](./post-compaction-context.sh) | `SessionStart` (compact)   | Restore git context + original prompt after compaction |
| [auto-format.sh](./auto-format.sh)                         | `PostToolUse` (Write/Edit) | Auto-run Prettier/Black on edited files                |
| [sound-notifications.json](./sound-notifications.json)     | Multiple                   | Play sound effects on session events                   |

## Installation

### 1. Copy scripts to hooks directory

```bash
mkdir -p ~/.claude/hooks
cp auto-approve-reads.sh post-compaction-context.sh auto-format.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh
```

### 2. Add to settings.json

Add the following to your `~/.claude/settings.json` under the `"hooks"` key:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Read|Glob|Grep",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/auto-approve-reads.sh"
          }
        ]
      }
    ],
    "SessionStart": [
      {
        "matcher": "compact",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/post-compaction-context.sh"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/auto-format.sh",
            "async": true,
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

### 3. Sound notifications (optional)

See [sound-notifications.json](./sound-notifications.json) for a configuration template.

**Bring your own sounds**: This repo does not include audio files. Place your own `.mp3` or `.wav` files in `~/.claude/hooks/sounds/` and update the paths in the template. Good sources for free notification sounds include [freesound.org](https://freesound.org) (CC0/Creative Commons) and [soundsnap.com](https://soundsnap.com). Or use your favorite game/movie clips for personal use — just don't redistribute copyrighted audio.

**macOS**: Uses `afplay` (built-in)
**Linux**: Replace `afplay` with `paplay` (PulseAudio) or `aplay` (ALSA)

## Requirements

- **auto-approve-reads.sh**: No dependencies
- **post-compaction-context.sh**: `jq`, `git`
- **auto-format.sh**: `jq`, `npx` (for Prettier), optionally `python3` + `black`
- **sound-notifications**: `afplay` (macOS) or `paplay`/`aplay` (Linux)

## How Hooks Work

Hooks are shell commands that execute at specific points in Claude Code's lifecycle. They receive JSON input on stdin and can return decisions via exit codes and JSON output.

- **Exit 0**: Success (tool call proceeds)
- **Exit 2**: Block (tool call denied, stderr fed back to Claude)
- **async: true**: Run in background without blocking

See the [official hooks documentation](https://code.claude.com/docs/en/hooks) for details.
