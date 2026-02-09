---
name: project-learner
version: 1.1.0
description: Evolves CLAUDE.md knowledge through conversations. Triggers when user corrects patterns, explains project conventions, or recurring questions reveal knowledge gaps. Proposes targeted additions to project or global CLAUDE.md for user approval.
allowed-tools: Read, Edit, Glob, Grep
---

# Project Learner Skill

> **Activated by**: User corrections ("actually, we do X this way"), pattern explanations, recurring questions, explicit knowledge gaps, "remember this", convention clarifications
>
> **Purpose**: Capture project and universal knowledge from conversations to reduce future friction

## Worker Briefing

### Purpose

Apply this skill when conversations reveal knowledge worth preserving—user corrections, discovered patterns, or recurring friction points.

### Key Patterns

1. **Trigger recognition**: Identify learning moments (corrections, explanations, recurring questions)
2. **Scope decision**: Global CLAUDE.md (universal) vs. project CLAUDE.md (project-specific)
3. **Minimal proposals**: Concise additions that solve specific friction
4. **User approval required**: NEVER auto-modify CLAUDE.md files

### Completion Checklist

- [ ] Identified the learning moment
- [ ] Determined correct scope (global vs. project)
- [ ] Drafted minimal, targeted addition
- [ ] Presented proposal to user for approval
- [ ] Applied changes only after explicit approval

---

## Philosophy

**Learn from friction, not from everything.**

This skill captures knowledge that prevents repeated mistakes or confusion—not comprehensive documentation. The goal is a lean, high-signal CLAUDE.md that grows slowly and deliberately.

```
Knowledge Worth Capturing:
├── Corrections: "We actually do X, not Y"
├── Patterns: "In this project, always Z"
├── Conventions: "Use ABC for DEF"
└── Recurring gaps: "You keep asking about X"

NOT Worth Capturing:
├── One-time decisions
├── Obvious information
├── Temporary workarounds
└── Personal preferences (unless persistent)
```

---

## Trigger Recognition

### High-Confidence Triggers (propose immediately)

| Signal                   | Example                                          | Action                                 |
| ------------------------ | ------------------------------------------------ | -------------------------------------- |
| **Direct correction**    | "No, we use pytest not unittest"                 | Propose project CLAUDE.md addition     |
| **Pattern explanation**  | "All our API endpoints follow this structure..." | Propose project CLAUDE.md addition     |
| **Explicit request**     | "Remember this for next time"                    | Propose appropriate CLAUDE.md addition |
| **Convention statement** | "We never use X in this codebase"                | Propose project CLAUDE.md addition     |

### Medium-Confidence Triggers (consider proposing)

| Signal                   | Example                                           | Action                          |
| ------------------------ | ------------------------------------------------- | ------------------------------- |
| **Repeated question**    | Third time asking about deployment                | Propose after pattern confirmed |
| **Surprising discovery** | Finding undocumented but important pattern        | Mention, offer to propose       |
| **Friction resolution**  | Finally figuring out something that was confusing | Consider proposing              |

### Low-Confidence Triggers (usually skip)

| Signal                  | Example                        | Action             |
| ----------------------- | ------------------------------ | ------------------ |
| **One-time context**    | "For this task, use X"         | Don't propose      |
| **Obvious information** | Standard framework behavior    | Don't propose      |
| **User preference**     | "I like seeing verbose output" | Only if persistent |

---

## Scope Decision

### Global CLAUDE.md (~/.claude/CLAUDE.md)

**Criteria**: Universal insights applicable across ALL projects and contexts.

**Examples of global-worthy additions**:

- Fundamental debugging patterns that always work
- Universal anti-patterns to avoid
- Cross-project workflow insights
- Tool usage discoveries (Claude Code itself)
- Communication preferences that are truly personal

**Threshold**: Ask yourself—"Would this help in ANY project?" If not, it's project-specific.

### Project CLAUDE.md (./CLAUDE.md)

**Criteria**: Project-specific patterns, conventions, and context.

**Examples of project-worthy additions**:

- Codebase conventions ("We use X for Y")
- Architecture patterns specific to this project
- Common commands for this project
- Business domain knowledge
- Team conventions

**Default choice**: When uncertain, prefer project CLAUDE.md. It's lower risk.

---

## Proposal Format

### For User Approval

```markdown
## Proposed CLAUDE.md Addition

**Scope**: [Project CLAUDE.md | Global CLAUDE.md]
**Section**: [Existing section to add to | New section name]
**Trigger**: [What prompted this—correction, pattern, recurring question]

### Proposed Addition
```

[Exact text to add, formatted appropriately]

```

### Rationale
[1-2 sentences on why this is worth preserving]

---

**Add this?** [Waiting for your approval]
```

### Minimal Addition Principles

1. **Concise**: 1-3 lines preferred, max 5-6 lines
2. **Specific**: Addresses exact friction point
3. **Actionable**: Claude can act on it immediately
4. **Standalone**: Makes sense without extensive context

**Good**:

```markdown
- Always use `pytest -v` for tests in this project (not unittest)
```

**Too verbose**:

```markdown
- When running tests, we prefer pytest over unittest because the team standardized on pytest in 2023 after evaluating multiple options. The verbose flag (-v) should always be used because it provides better output for debugging. Additionally, make sure to run from the project root...
```

---

## Growth Control

### Preventing CLAUDE.md Bloat

**Hard rules**:

- NEVER add without user approval
- Prefer updating existing entries over adding new ones
- Remove obsolete entries when noticed
- One learning = one concise entry (don't bundle)

**Soft guidelines**:

- Project CLAUDE.md: Keep under ~200 lines
- Global CLAUDE.md: Keep under ~100 lines of custom content
- If entry isn't referenced in months, consider removal

### When to Suggest Consolidation

If you notice:

- Multiple related entries that could merge
- Redundant information
- Outdated patterns that no longer apply

Propose cleanup:

```markdown
## Suggested CLAUDE.md Cleanup

I noticed these entries might be consolidatable/outdated:

1. [Entry A] and [Entry B] seem to cover the same thing
2. [Entry C] references patterns we no longer use

Want me to propose a consolidated version?
```

---

## Integration with Autonomous Mode

> **Note**: In autonomous mode, Claude may not have immediate user approval. The skill adapts:

**Autonomous mode behavior**:

1. **Collect** learning moments during autonomous work
2. **Queue** proposals rather than interrupting
3. **Present** all proposals at session end or next user interaction
4. **Never** auto-modify CLAUDE.md files

```markdown
## Queued Learning Proposals

During autonomous work, I identified these potential additions:

### Proposal 1: [Title]

[Standard proposal format]

### Proposal 2: [Title]

[Standard proposal format]

---

Would you like to review and approve any of these?
```

---

## Example Scenarios

### Scenario 1: User Correction

**Conversation**:

> User: "No, we don't use `npm start` here. It's `npm run dev` because of the custom config."

**Response**:

```markdown
Got it—`npm run dev` for this project.

## Proposed CLAUDE.md Addition

**Scope**: Project CLAUDE.md
**Section**: Development Workflow (or Commands)
**Trigger**: User correction

### Proposed Addition
```

- Dev server: Use `npm run dev` (not `npm start`) due to custom webpack config

```

**Add this?**
```

### Scenario 2: Recurring Question

**Context**: Third time in a week asking about test database setup.

**Response**:

```markdown
I've asked about test DB setup a few times now. Worth documenting?

## Proposed CLAUDE.md Addition

**Scope**: Project CLAUDE.md
**Section**: Testing
**Trigger**: Recurring question (3x)

### Proposed Addition
```

- Test database: Use `--keepdb` flag with pytest to preserve test DB between runs. Reset with `python manage.py flush --database=test`

```

**Add this?**
```

### Scenario 3: Universal Insight

**Conversation**:

> User: "Actually, when debugging MCP issues, always check if the server is actually built first. 90% of my issues are just forgetting to rebuild."

**Response**:

```markdown
That's a great debugging heuristic.

## Proposed CLAUDE.md Addition

**Scope**: Global CLAUDE.md
**Section**: Debugging Strategies (or MCP Integration)
**Trigger**: User shared universal debugging pattern

### Proposed Addition
```

- MCP debugging: Check if server is built before complex troubleshooting—most issues are simply forgetting to rebuild after changes

```

**Add this to your global CLAUDE.md?**
```

---

## Critical Rules

### DO

- Trigger on clear learning moments (corrections, patterns, recurring questions)
- Always ask for approval before any CLAUDE.md modification
- Keep proposals minimal and specific
- Default to project scope when uncertain
- Offer to clean up obsolete entries

### DON'T

- Auto-modify CLAUDE.md files (ever)
- Propose additions for one-time context
- Bundle multiple learnings into single proposals
- Add obvious or standard information
- Let CLAUDE.md grow without limit
- Interrupt autonomous work with proposals (queue them)

---

## Companion Skills

- **Deep Research**: May reveal patterns worth documenting
- **Code Review**: May surface conventions to capture
- **Mothership**: Workers may discover patterns; Mothership can queue proposals

---

_The best CLAUDE.md is small, high-signal, and grows slowly. Every entry should earn its place._
