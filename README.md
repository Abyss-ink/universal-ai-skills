# Claude Code Skills

A collection of reusable skills for [Claude Code](https://claude.ai/code) that extend Claude's capabilities with domain expertise, structured methodologies, and multi-agent orchestration.

## What are Skills?

![Claude And Skills](assets/claude_and_skills.png)

Skills are markdown files that provide Claude with specialized knowledge and workflows. When your request matches a skill's description, Claude automatically applies the relevant patterns, frameworks, and best practices.

**Key benefits**:

- Domain expertise without re-explaining context each time
- Consistent methodologies across sessions
- Multi-agent orchestration for complex tasks
- Structured outputs and quality patterns

## Available Skills

| Skill                                                 | Description                                                                 |
| ----------------------------------------------------- | --------------------------------------------------------------------------- |
| [**deep-research**](./deep-research/SKILL.md)         | Perplexity-like web research with source citations and structured synthesis |
| [**business**](./business/SKILL.md)                   | Strategic frameworks (SWOT, JTBD, Porter's Five Forces) and growth analysis |
| [**code-review**](./code-review/SKILL.md)             | Security-first code review with OWASP checklist and performance patterns    |
| [**brainstormer**](./brainstormer/SKILL.md)           | Divergent thinking, Six Hats methodology, lateral exploration               |
| [**challenger**](./challenger/SKILL.md)               | First-principles reasoning, steel-manning, logical fallacy detection        |
| [**mothership**](./mothership/SKILL.md)               | Multi-agent orchestration with shared whiteboards and worker coordination   |
| [**testing**](./testing/SKILL.md)                     | Test execution, validation, and preliminary failure investigation           |
| [**project-learner**](./project-learner/SKILL.md)     | Evolves CLAUDE.md knowledge through conversation patterns                   |
| [**sm-trend-analyzer**](./sm-trend-analyzer/SKILL.md) | Social media trend analysis and platform-specific content strategy          |

## Hooks & Commands

Beyond skills, this repo includes workflow automation tools:

### [Hooks](./hooks/)

Ready-to-use hook scripts for `~/.claude/settings.json`:

| Hook                        | Event                      | Purpose                                                |
| --------------------------- | -------------------------- | ------------------------------------------------------ |
| **auto-approve-reads**      | `PreToolUse`               | Skip approval dialogs for Read/Glob/Grep               |
| **post-compaction-context** | `SessionStart` (compact)   | Restore git context + original prompt after compaction |
| **auto-format**             | `PostToolUse` (Write/Edit) | Auto-run Prettier/Black on edited files                |
| **sound-notifications**     | Multiple                   | Play sound effects on session events                   |

### [Commands](./commands/)

Slash commands installable to `~/.claude/commands/`:

| Command         | Purpose                                         |
| --------------- | ----------------------------------------------- |
| **/checkpoint** | Create a git safety commit before risky changes |

## Installation

### Quick Setup (Symlink)

Symlink the skills to your Claude skills directory for automatic updates:

```bash
# Clone the repository
git clone https://github.com/Abyss-ink/universal-ai-skills
cd claude-skills

# Create symlinks to your Claude skills directory
for skill in */; do
    if [ -d "$skill" ] && [ "$skill" != ".git/" ]; then
        ln -sf "$(pwd)/$skill" ~/.claude/skills/
    fi
done
```

### Alternative: Copy

Copy skills if you prefer to manage them independently:

```bash
cp -r ./* ~/.claude/skills/
```

### Install Hooks & Commands

```bash
# Copy hook scripts
mkdir -p ~/.claude/hooks
cp hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Symlink commands
mkdir -p ~/.claude/commands
ln -sf "$(pwd)/commands"/*.md ~/.claude/commands/
```

Then merge the hook configurations from [`hooks/README.md`](./hooks/README.md) into your `~/.claude/settings.json`.

### Verify Installation

```bash
ls -la ~/.claude/skills/

# Should show:
# brainstormer/
# business/
# challenger/
# code-review/
# deep-research/
# mothership/
# project-learner/
# sm-trend-analyzer/
# testing/
```

## Usage

### Automatic Activation

Skills activate automatically through semantic matching:

| You say...                             | Skill activates |
| -------------------------------------- | --------------- |
| "Research how rate limiting works"     | deep-research   |
| "Review this code for security issues" | code-review     |
| "Let's brainstorm solutions for..."    | brainstormer    |
| "Challenge this proposal"              | challenger      |
| "Spawn multiple agents to analyze..."  | mothership      |
| "What's the growth strategy here?"     | business        |
| "Run the tests and verify"             | testing         |

### Manual Invocation

Invoke skills explicitly with slash commands:

```
/deep-research
/code-review
/brainstormer
```

## Skill Highlights

### deep-research

Conducts structured web research with source quality tiers:

- **Tier 1**: Official docs, academic papers, RFCs
- **Tier 2**: Expert blogs, established tech blogs, high-quality Stack Overflow
- **Tier 3**: Medium, Dev.to, Reddit (cross-reference required)

Outputs structured reports with citations.

### mothership

Orchestrates multiple agents for complex tasks:

```
┌─────────────────────────────────────────────┐
│              MOTHERSHIP (You)               │
│  • Decomposes tasks into worker assignments │
│  • Creates shared whiteboard for comms      │
│  • Synthesizes results from all workers     │
├─────────────────────────────────────────────┤
│         MISSION WHITEBOARD (.md)            │
│  Workers read/write findings here           │
├─────────────────────────────────────────────┤
│  ┌────────┐ ┌────────┐ ┌────────┐          │
│  │Worker 1│ │Worker 2│ │Worker 3│          │
│  │Research│ │Analyze │ │Implement│         │
│  └────────┘ └────────┘ └────────┘          │
└─────────────────────────────────────────────┘
```

**Resource limits**: 2-4 workers optimal, 6 max. Each worker consumes full API context.

### brainstormer + challenger

Use together for robust ideation:

1. **brainstormer** generates divergent ideas without judgment
2. **challenger** stress-tests the best ideas with first-principles reasoning

### project-learner

Captures knowledge from conversations to reduce repeated friction:

- Triggers on user corrections and pattern explanations
- Proposes minimal CLAUDE.md additions
- Always requires user approval before changes

## Creating Custom Skills

### Skill Structure

```
my-skill/
└── SKILL.md
```

### SKILL.md Template

```markdown
---
name: my-skill
version: 1.0.0
description: Clear description with trigger keywords. Use when...
---

# My Skill

> **Activated by**: trigger phrases, keywords
>
> **Purpose**: What this skill helps accomplish

## Worker Briefing

### Purpose

[Brief summary for multi-agent contexts]

### Key Patterns

1. [Pattern 1]
2. [Pattern 2]

### Completion Checklist

- [ ] [Criterion 1]
- [ ] [Criterion 2]

---

## Core Methodology

[Main content, frameworks, patterns]

## Output Templates

[Expected output formats]

## Critical Rules

### DO

- [Best practice]

### DON'T

- [Anti-pattern]
```

### Best Practices

- **Under 500 lines**: Use progressive disclosure—start simple, add depth
- **Clear triggers**: Include specific phrases in the description
- **Copy-paste examples**: Make it easy to use immediately
- **Worker Briefing section**: Enables multi-agent orchestration via mothership
- **Version your skills**: Track changes with semantic versioning

## Multi-Agent Orchestration

The **mothership** skill enables spawning multiple workers for complex tasks.

### Mission Structure

```
.claude/missions/
└── <mission_name>/
    ├── whiteboard.md      # Shared communication
    ├── context.md         # Mission background
    └── artifacts/         # Worker outputs
        ├── alpha_findings.md
        └── beta_findings.md
```

### Worker Output Requirements

All workers must:

1. Save findings to `artifacts/<worker_name>_findings.md`
2. Add brief summary to whiteboard
3. Update status only after artifact is saved

### Skill Inheritance Warning

> Subagents spawned via Task tool do NOT inherit skills. Include skill summaries inline in worker prompts or instruct workers to read skill files.

## No MCP Required

These skills use Claude's built-in capabilities:

- Native WebSearch for research
- Built-in file reading and editing
- Bash for system operations
- Task tool for multi-agent spawning

No external MCP servers need configuration.

## Contributing

To add or improve skills:

1. Fork this repository
2. Create/modify skill in its own directory
3. Follow the SKILL.md template structure
4. Include Worker Briefing section for mothership compatibility
5. Submit PR with description of changes

## License

MIT License - Use, modify, and distribute freely.

---

_Skills extend Claude's abilities. Use them to work faster and think more systematically._
