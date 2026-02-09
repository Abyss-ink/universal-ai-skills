# Claude Code Commands

Reusable slash commands for Claude Code. These provide quick-access workflows invokable via `/command-name`.

## Available Commands

| Command                        | Purpose                                         |
| ------------------------------ | ----------------------------------------------- |
| [/checkpoint](./checkpoint.md) | Create a git safety commit before risky changes |

## Installation

### Symlink (recommended)

```bash
# Symlink all commands to your Claude commands directory
ln -sf "$(pwd)"/*.md ~/.claude/commands/
```

### Copy

```bash
mkdir -p ~/.claude/commands
cp *.md ~/.claude/commands/
```

## Usage

In any Claude Code session:

```
/checkpoint
```

## Creating Custom Commands

Create a markdown file in `.claude/commands/` with YAML frontmatter:

```markdown
---
description: What this command does (shown in autocomplete)
allowed-tools: Bash, Read, Edit
---

Instructions for Claude when this command is invoked.
```

The filename (minus `.md`) becomes the slash command name.

See the [official skills documentation](https://code.claude.com/docs/en/skills) for details.
