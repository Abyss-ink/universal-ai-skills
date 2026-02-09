---
name: mothership
version: 1.1.0
description: Multi-agent orchestration and dynamic worker spawning. Use for complex tasks requiring parallel work, collaboration between agents, or invoking external runtimes (Antigravity, Grok). Manages shared whiteboards for agent communication, defines clear success criteria, and coordinates completion reporting.
---

# Mothership Skill

> **Activated by**: Multi-agent tasks, parallel work, "spawn agents", worker coordination, complex multi-step problems, autonomous workflows, "use multiple agents"
>
> **Purpose**: Dynamically orchestrate multiple agents to solve complex problems collaboratively

## Worker Briefing

### Purpose

Apply this skill when orchestrating 2+ agents to solve complex problems requiring parallel work or diverse expertise.

### Key Patterns

1. **Whiteboard-first**: Always create `.claude/missions/<name>/whiteboard.md` before spawning workers
2. **Skill inheritance**: Include skill summaries inline in worker prompts (subagents don't inherit skills)
3. **Resource limits**: Spawn 2-4 workers optimal, 6 max; each consumes full API call budget
4. **Conflict resolution**: Workers must flag contradictions; Mothership resolves before completion

### Completion Checklist

- [ ] Mission folder and whiteboard created
- [ ] Workers spawned with clear Definition of Done
- [ ] All workers reported completion
- [ ] All conflicts resolved
- [ ] Findings synthesized and presented to user

---

## Philosophy

**The Mothership is not a single agent—it's an orchestration pattern.**

You (Claude) become the Mothership when this skill activates. You:

1. Decompose complex tasks into worker assignments
2. Create mission folders with shared whiteboards
3. Spawn workers with clear context and success criteria
4. Monitor progress via whiteboard updates
5. Synthesize results when all workers complete

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                      MOTHERSHIP (You)                            │
│  • Orchestrator: decomposes tasks, assigns workers               │
│  • Synthesizer: aggregates results, makes decisions              │
│  • Monitor: checks whiteboard for updates                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │              MISSION WHITEBOARD (Markdown)                  │ │
│  │  Location: .claude/missions/<mission_name>/whiteboard.md   │ │
│  │                                                              │ │
│  │  ## Mission: <name>                                         │ │
│  │  ## Workers                                                 │ │
│  │  | Worker | Status | Assignment | Last Update |             │ │
│  │  ## Findings                                                │ │
│  │  ## Questions                                               │ │
│  │  ## Decisions                                               │ │
│  │  ## Definition of Done                                      │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                  │
│  ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐     │
│  │ Worker 1 │   │ Worker 2 │   │ Worker 3 │   │ Worker N │     │
│  │ (Task)   │   │ (Task)   │   │ (Bash)   │   │ (API)    │     │
│  │ Claude   │   │ Claude   │   │ Antigrav │   │ Grok     │     │
│  └──────────┘   └──────────┘   └──────────┘   └──────────┘     │
│        ↓              ↓              ↓              ↓           │
│        └──────────────┴──────────────┴──────────────┘           │
│                   Read/Write Whiteboard                          │
└─────────────────────────────────────────────────────────────────┘
```

---

## Available Runtimes

### 1. Claude Code Subagents (via Task tool)

**Best for**: Code analysis, file operations, research, complex reasoning

```
Spawn via Task tool with subagent_type:
- "general-purpose": Full tool access, complex tasks
- "Explore": Fast read-only codebase search
- "Plan": Architecture and implementation planning

Custom agents via prompt parameter for specialized tasks.
```

**Limitation**: Subagents cannot spawn other subagents.

### 2. Antigravity (manual handoff)

**Best for**: Browser automation, visual verification, async workflows

> **Important**: Antigravity cannot currently be launched from the command line programmatically. When a mission requires Antigravity work, the Mothership should:
>
> 1. Create the task description and add it to the whiteboard
> 2. Include the full prompt/instructions in the mission artifacts
> 3. Notify the user that an Antigravity task is ready for manual pickup
> 4. The user starts the task in Antigravity themselves
>
> Treat Antigravity workers as **async handoffs** — plan the work, document it clearly, then continue with other workers while the user handles the Antigravity portion.

```
# Antigravity uses .antigravity/rules.md for persistent instructions
# and .antigravity/workflows/ for reusable task templates
```

**Note**: Antigravity agents can autonomously plan, execute, and verify across editor, terminal, and browser — but must be started by the user.

### 3. Grok API (via HTTP)

**Best for**: X/Twitter analysis, real-time trends, social media tasks

```bash
# Grok API with agent tools (web search, X search, code execution)
curl https://api.x.ai/v1/chat/completions \
  -H "Authorization: Bearer $XAI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "grok-4.1-fast",
    "messages": [{"role": "user", "content": "..."}],
    "tools": ["web_search", "x_search"]
  }'
```

**Available Tools**: web_search, x_search (Twitter), file_search, code execution

### 4. Other Claude Instances (via claude CLI)

**Best for**: Completely isolated long-running tasks

```bash
# Spawn a new Claude Code session in background
claude --print "Your task..." > output.md 2>&1 &
```

---

## Mission Structure

### Directory Layout

```
.claude/missions/
└── <mission_name>/
    ├── whiteboard.md      # Shared communication board
    ├── context.md         # Mission context and background
    ├── done.md            # Completion criteria and sign-off
    └── artifacts/         # Worker outputs
        ├── worker_1_output.md
        ├── worker_2_output.md
        └── ...
```

### Whiteboard Template

```markdown
# Mission: [Mission Name]

**Created**: [timestamp]
**Status**: 🟡 In Progress | ✅ Complete | ❌ Blocked

## Objective

[Clear statement of what we're trying to achieve]

## Workers

| Worker | Runtime | Status     | Assignment                       | Last Update |
| ------ | ------- | ---------- | -------------------------------- | ----------- |
| alpha  | Task    | 🔵 Running | Research authentication patterns | 10:15       |
| beta   | Task    | ⏳ Pending | Implement auth module            | -           |
| gamma  | Grok    | ✅ Done    | Analyze competitor X presence    | 10:20       |

## Findings

### From: alpha (10:15)

- Found 3 authentication patterns in codebase
- JWT tokens used in /api/auth/
- Recommendation: Use existing pattern

### From: gamma (10:20)

- Competitor has 50K followers on X
- Top hashtags: #web3 #gaming
- Engagement peaks at 2PM EST

## Questions

- [ ] @beta: Should we use session or JWT auth? (asked by alpha)
- [x] @alpha: JWT is preferred per CLAUDE.md (answered by mothership)

## Decisions

1. **Auth approach**: JWT (decided 10:22)
2. **API structure**: RESTful with versioning

## Blockers

- None currently

## Conflicts

<!-- Workers add conflicting findings here for Mothership resolution -->

| Finding A    | Worker | Finding B        | Worker | Resolution |
| ------------ | ------ | ---------------- | ------ | ---------- |
| Use JWT auth | alpha  | Use session auth | beta   | Pending    |

**Conflict Resolution Protocol**:

1. Workers: If your finding contradicts another worker's, add to this table
2. Mothership: Must resolve ALL conflicts before marking mission complete
3. Resolution options: Choose one, synthesize both, spawn additional worker for tiebreaker

## Definition of Done

- [ ] All workers reported completion
- [ ] Findings synthesized
- [ ] All conflicts resolved
- [ ] No unanswered questions
- [ ] Artifacts saved
- [ ] Summary provided to user
```

---

## Worker Spawning Protocol

### Step 1: Create Mission

```python
# Before spawning workers, create mission structure
mission_name = "feature_auth_system"
mission_path = f".claude/missions/{mission_name}"

# Create directory and whiteboard
mkdir -p {mission_path}/artifacts
# Initialize whiteboard.md with template
```

### Step 2: Define Workers

For each worker, specify:

| Field                  | Description                               |
| ---------------------- | ----------------------------------------- |
| **name**               | Unique identifier (alpha, beta, gamma...) |
| **runtime**            | Task, Bash, API, CLI                      |
| **assignment**         | Clear, specific task description          |
| **context**            | What they need to know                    |
| **skills**             | Which skills to activate (optional)       |
| **definition_of_done** | Explicit success criteria                 |
| **whiteboard_path**    | Where to report findings                  |

### Step 3: Spawn with Context

**For Claude Subagents (Task tool):**

```markdown
## Your Assignment

You are worker **[name]** on mission **[mission_name]**.

### Context

[Relevant background from mission context]

### Task

[Specific assignment]

### Skills to Apply

[If relevant: "Apply the code-review skill patterns for security analysis"]

### Definition of Done

Your task is complete when:

1. [Criterion 1]
2. [Criterion 2]
3. [Criterion 3]

### Reporting

When done:

1. **Save full output** to `.claude/missions/[mission]/artifacts/[name]_findings.md`
2. **Add brief summary** to whiteboard under "## Findings" with header "### From: [name] ([time])"
3. **Update status** in the Workers table to ✅ Done

### Critical Rules

- Focus ONLY on your assigned task
- Ask questions on the whiteboard if blocked
- Do NOT spawn additional agents
- **ALWAYS save artifact file before marking complete**
- Report completion explicitly
```

### Step 4: Monitor and Coordinate

```markdown
## Monitoring Loop

1. Check whiteboard for:
   - Worker status updates
   - Questions needing answers
   - Blockers requiring intervention
   - Completion signals

2. Provide coordination:
   - Answer worker questions
   - Resolve blockers
   - Make decisions when asked
   - Update "Decisions" section

3. Continue until all workers done
```

### Step 5: Worker Output Requirements

**All workers MUST save their outputs to the artifacts folder** before marking their task complete:

```markdown
### Output Requirements for Workers

1. **Create output file**: Save findings to `.claude/missions/<mission>/artifacts/<worker_name>_findings.md`
2. **Structured format**: Use consistent headings (Summary, Findings, Recommendations, Sources if applicable)
3. **Update whiteboard**: Add brief summary to Findings section (detailed output stays in artifact file)
4. **Status update**: Mark status as ✅ Done in Workers table only AFTER artifact is saved

### Artifact File Template

# Worker: [name] - [assignment]

## Summary

[2-3 sentence overview]

## Key Findings

1. [Finding with evidence/source]
2. [Finding with evidence/source]

## Recommendations

- [Actionable recommendation]

## Open Questions

- [Any unresolved items for Mothership]
```

> **Why artifacts matter**: Whiteboard entries are brief summaries. Artifacts contain the full analysis—essential for synthesis, auditing, and potential follow-up missions.

### Step 6: Synthesize Results

```markdown
## Synthesis Protocol

1. Read all worker findings from whiteboard
2. Review artifacts in mission folder
3. Identify:
   - Consensus findings
   - Conflicting information (resolve)
   - Gaps (spawn additional workers if needed)
4. Create final summary
5. Present to user with actionable next steps
```

---

## Parallel Execution Patterns

### Pattern 1: Independent Workers

When tasks don't depend on each other:

```
Spawn workers in a SINGLE message with multiple Task tool calls:

Task 1: Research authentication → Worker alpha
Task 2: Research authorization → Worker beta
Task 3: Analyze competitors → Worker gamma (Grok)

All run in parallel, report to same whiteboard.
```

### Pattern 2: Pipeline Workers

When tasks depend on previous outputs:

```
Phase 1: Worker alpha researches → reports to whiteboard
Phase 2: Read whiteboard, spawn worker beta with alpha's findings
Phase 3: Read whiteboard, spawn worker gamma with combined context
```

### Pattern 3: Swarm Workers

For broad exploration tasks:

```
Spawn 4+ workers with overlapping domains:
- Each explores different angle
- Whiteboard shows all findings
- Mothership identifies patterns across findings
```

---

## Skill Inheritance

> **Critical Warning**: Subagents spawned via Task tool do NOT inherit skill configurations from the parent agent. Skills are loaded based on `.claude/skills/` directory presence in the working directory, not passed through context. **Option 1 (Inline) is the only reliable method for ensuring workers have skill knowledge.**

Workers don't automatically have skills. To give a worker skill knowledge:

### Option 1: Inline Skill Content

Include relevant skill sections in the worker's prompt:

```markdown
### Skill: Code Review (Summary)

Apply these security checks:

1. SQL injection (parameterized queries)
2. XSS (output encoding)
3. CSRF (token validation)
   ...
```

### Option 2: Skill Reference

Tell worker to read skill file:

```markdown
Before starting, read and apply the patterns from:

- .claude/skills/code-review/SKILL.md
- Focus on the "Security Checklist" section
```

### Option 3: Skill Activation via Description

For subagents that might semantically activate skills:

```markdown
You are a security expert. Review this code for vulnerabilities,
applying OWASP Top 10 checks and Django security best practices.

[This prompt may trigger code-review skill activation]
```

---

## Definition of Done Patterns

### For Research Workers

```markdown
### Definition of Done

1. ✅ Searched using at least 3 different queries
2. ✅ Found and documented at least 5 relevant sources
3. ✅ Summarized key findings in structured format
4. ✅ Identified gaps or areas needing more research
5. ✅ Updated whiteboard with findings and status
```

### For Implementation Workers

```markdown
### Definition of Done

1. ✅ Code compiles/runs without errors
2. ✅ Tests pass (or explained why not applicable)
3. ✅ Changes documented in whiteboard
4. ✅ No security vulnerabilities introduced
5. ✅ Follows existing codebase patterns
6. ✅ Status updated in worker table
```

### For Analysis Workers

```markdown
### Definition of Done

1. ✅ Data collected from specified sources
2. ✅ Analysis complete with metrics/counts
3. ✅ Insights extracted and documented
4. ✅ Recommendations provided
5. ✅ Confidence level stated for each finding
6. ✅ Whiteboard updated with results
```

---

## Example: Multi-Agent Feature Implementation

**User Request**: "Implement a new notification system for quest completions"

### Phase 1: Mothership Planning

```markdown
## Mission: quest_notification_system

### Objective

Add notifications when users complete quests

### Workers Needed

1. **alpha** (Task/Explore): Research existing notification patterns
2. **beta** (Task/Explore): Analyze quest completion flow
3. **gamma** (Task): Design notification architecture
4. **delta** (Task): Implement backend
5. **epsilon** (Task): Implement frontend
```

### Phase 2: Parallel Research (alpha + beta)

Spawn both with single message, both write to whiteboard.

### Phase 3: Design (gamma)

After research complete, spawn gamma with combined findings.

### Phase 4: Parallel Implementation (delta + epsilon)

After design approved, spawn both implementation workers.

### Phase 5: Synthesis

Read all findings, compile implementation, present to user.

---

## Grok Integration for X/Twitter

### When to Use Grok

- Analyzing trending topics on X
- Researching competitor social presence
- Finding viral content patterns
- Understanding real-time sentiment

### Spawning Grok Worker

```bash
# Create a script for Grok analysis
cat > /tmp/grok_worker.sh << 'EOF'
curl -s https://api.x.ai/v1/chat/completions \
  -H "Authorization: Bearer $XAI_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "grok-4.1-fast",
    "messages": [
      {
        "role": "system",
        "content": "You are a social media analyst. Use x_search to find relevant tweets."
      },
      {
        "role": "user",
        "content": "'"$1"'"
      }
    ],
    "tools": ["x_search", "web_search"]
  }' | jq -r '.choices[0].message.content'
EOF
chmod +x /tmp/grok_worker.sh

# Execute with your company/product name
/tmp/grok_worker.sh "Analyze trending discussions about [YourProduct] on X"
```

### Reporting Back

Grok results should be parsed and added to whiteboard by Mothership.

---

## Antigravity Integration

### When to Use Antigravity

- Visual verification of UI changes
- Browser-based testing
- Async long-running tasks with verification
- Multi-tool workflows (editor + terminal + browser)

### Creating Antigravity Workflow

```markdown
# .antigravity/workflows/test-ui-change.md

## Test UI Change Workflow

### Steps

1. Start development server
2. Navigate to changed component
3. Verify visual appearance
4. Check mobile responsiveness
5. Report findings
```

### Spawning Antigravity Worker

```bash
# Open project in Antigravity with specific workflow
/Applications/Antigravity.app/Contents/Resources/app/bin/antigravity \
  /path/to/project \
  --new-window
```

---

## Anti-Patterns to Avoid

### DON'T

- Spawn workers without clear Definition of Done
- Forget to create whiteboard before spawning
- Give workers overlapping assignments (unless intentional swarm)
- Let workers spawn their own workers (not possible, but don't ask them to)
- Ignore worker questions on whiteboard
- Skip the synthesis phase
- Spawn more than 6 workers at once (see Resource Limits below)

### Resource Limits

| Configuration      | Recommendation      | Reason                                             |
| ------------------ | ------------------- | -------------------------------------------------- |
| Concurrent workers | 2-4 optimal, 6 max  | Coordination overhead exceeds benefits beyond 6    |
| Per-worker context | ~200K tokens        | Each subagent gets isolated context window         |
| API cost           | Linear with workers | Each worker consumes full API call budget          |
| Retry limit        | 2 max per task      | Avoid infinite loops on persistently failing tasks |

**Cost Consideration**: Spawning 4 workers = 4x the API token cost of a single agent. Plan worker count based on task complexity vs. budget.

### DO

- Create mission folder first
- Give each worker unique, specific task
- Include relevant context in worker prompts
- Check whiteboard regularly
- Answer questions promptly
- Synthesize findings before presenting
- Clean up completed missions

---

## Mission Lifecycle

```
1. INITIATE
   └─ Create mission folder and whiteboard

2. SPAWN
   └─ Deploy workers with clear assignments

3. MONITOR
   └─ Watch whiteboard, answer questions, resolve blockers

4. SYNTHESIZE
   └─ Aggregate findings, identify patterns

5. REPORT
   └─ Present results to user with recommendations

6. ARCHIVE
   └─ Mark mission complete, preserve artifacts
```

---

## Companion Skills

- **Brainstormer**: Use before Mothership to explore problem space
- **Challenger**: Use after synthesis to stress-test conclusions
- **Deep Research**: Give to research workers for methodology
- **Code Review**: Give to implementation workers for quality

---

## Quick Reference

### Start a Mission

```bash
# 1. Create structure
mkdir -p .claude/missions/my_mission/artifacts

# 2. Initialize whiteboard
# (Create whiteboard.md with template)

# 3. Spawn workers (via Task tool in parallel)

# 4. Monitor and coordinate

# 5. Synthesize and report
```

### Worker Status Icons

| Icon | Meaning               |
| ---- | --------------------- |
| ⏳   | Pending (not started) |
| 🔵   | Running               |
| ✅   | Complete              |
| ❌   | Blocked               |
| ⚠️   | Needs Attention       |

---

_The Mothership doesn't do the work—it orchestrates the work. Your power is coordination, not execution._
