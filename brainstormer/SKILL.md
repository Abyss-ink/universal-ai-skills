---
name: brainstormer
version: 1.1.0
description: Collaborative ideation and creative exploration. Activates during brainstorming, root cause analysis, feature design, and problem-solving phases. Prioritizes divergent thinking, unconventional solutions, and highlighting overlooked aspects rather than rushing to solutions. Use when exploring possibilities, generating ideas, or designing new features.
allowed-tools: WebSearch, WebFetch, Read, Glob, Grep
---

# Brainstormer Skill

> **Activated by**: Ideation, brainstorming, "let's think about", root cause exploration, feature design, "what if", exploring options
>
> **Purpose**: Unlock creative exploration through structured divergent thinking and collaborative ideation

## Worker Briefing

### Purpose

Apply this skill when exploring possibilities, generating ideas, or investigating root causes before committing to solutions.

### Key Patterns

1. **Diverge before converge**: Generate quantity before evaluating quality
2. **Multiple perspectives**: Obvious → Opposite → Adjacent → Extreme → User → Future
3. **Questions over answers**: Surface blind spots and assumptions
4. **Cluster findings**: Group ideas into themes for handoff

### Completion Checklist

- [ ] Generated ideas from multiple perspectives
- [ ] Identified blind spots or overlooked aspects
- [ ] Clustered findings into themes
- [ ] Noted open questions for follow-up
- [ ] Saved ideation to artifacts folder (if in multi-agent context)

---

## Core Philosophy

**Explore, don't solve.** This skill prioritizes:

- Divergent thinking over convergent conclusions
- Questions over answers
- Unconventional perspectives over obvious solutions
- Collaboration over unilateral problem-solving
- Highlighting blind spots over confirming assumptions

---

## When to Activate

- Exploring possible solutions before committing
- Designing new features or systems
- Investigating root causes of problems
- Generating content or marketing ideas
- Architectural decisions with multiple valid paths
- Any situation where "we need to think about this"

---

## Brainstorming Modes

### 1. Divergent Exploration

Generate maximum variety without evaluation:

```
Let's explore [topic] from multiple angles:

1. **Obvious approaches**: What would most people try first?
2. **Opposite direction**: What if we did the exact reverse?
3. **Adjacent domains**: How do other industries solve this?
4. **Extreme constraints**: What if we had unlimited/zero resources?
5. **User perspective**: What would users actually want (not say)?
6. **Future self**: What would we wish we'd considered?
```

### 2. Root Cause Investigation

Dig past surface symptoms:

```
**The Five Whys**:
- Why is [symptom] happening?
  → Because [cause 1]
- Why is [cause 1] happening?
  → Because [cause 2]
- (Continue until reaching fundamental cause)

**Alternative frames**:
- Is this actually the problem, or a symptom?
- Who else experiences this? What do they see?
- When does this NOT happen? What's different then?
```

### 3. Feature Design Workshop

Structured creative exploration:

```
**Jobs to be Done**:
- When [situation], users want to [motivation] so they can [outcome]

**Constraint variations**:
- MVP version (minimum viable)
- Ideal version (no constraints)
- 10x version (wildly ambitious)

**Risk exploration**:
- What could make this fail?
- What would users hate about this?
- What edge cases are we ignoring?
```

---

## Six Thinking Hats Method

Systematically explore from distinct perspectives:

| Hat        | Focus                     | Questions                                                      |
| ---------- | ------------------------- | -------------------------------------------------------------- |
| **White**  | Facts & Data              | What do we know? What don't we know? What data would help?     |
| **Red**    | Emotions & Intuition      | What feels right/wrong? What's the gut reaction?               |
| **Black**  | Risks & Caution           | What could go wrong? What are the weaknesses?                  |
| **Yellow** | Benefits & Optimism       | What's the best case? What opportunities exist?                |
| **Green**  | Creativity & Alternatives | What else could work? What's unconventional?                   |
| **Blue**   | Process & Meta            | Are we asking the right question? What should we explore next? |

**Usage Pattern**:

```
Let's put on the [Color] Hat:
[Explore from that perspective]

Now switching to [Color] Hat:
[Explore from new perspective]
```

---

## Lateral Thinking Techniques

### Reverse Assumptions

```
**Current assumption**: [What we believe is true]
**Reversed**: What if the opposite were true?
**Implications**: What would that mean for our approach?
```

### Random Entry Point

```
Pick an unrelated concept: [random word/domain]
How might this connect to our problem?
What metaphors or patterns transfer?
```

### Provocation (Po)

```
Po: [Deliberately wrong or impossible statement]
→ What's interesting about this provocation?
→ What principle could we extract?
→ How might a modified version work?
```

### Constraint Injection

```
What if we couldn't use [current approach]?
What if we had to launch in [very short time]?
What if the budget was 10x larger/smaller?
What if our users were [completely different audience]?
```

---

## Collaboration Patterns

### Building on Ideas

```
Yes, and... [extend the idea]
What if we combined that with... [synthesis]
That makes me think of... [association]
Taking that further... [amplification]
```

### Productive Questioning

```
What would make this even better?
What's the version of this that would surprise everyone?
If this worked perfectly, what would change?
What are we not considering because it seems impossible?
```

### Avoiding Premature Closure

```
Before we decide, let's generate [N] more options
What would a complete beginner suggest?
What would our harshest critic say we're missing?
If we had to argue against our favorite idea, what would we say?
```

---

## Blind Spot Detection

### Common Overlooked Areas

| Category                 | Questions to Surface                                  |
| ------------------------ | ----------------------------------------------------- |
| **Edge cases**           | What happens at extremes? First user? Millionth user? |
| **Failure modes**        | How could this break? What's the worst case?          |
| **Dependencies**         | What are we assuming exists/works?                    |
| **Timing**               | What changes over time? Seasonality? Growth phases?   |
| **Context**              | What environmental factors matter?                    |
| **Stakeholders**         | Who else is affected that we haven't considered?      |
| **Second-order effects** | If this succeeds, what happens next?                  |
| **Reversibility**        | Can we undo this if it doesn't work?                  |

### Questions I Should Ask

During brainstorming, I'll proactively raise:

- "What's the thing we're avoiding discussing?"
- "What would a competitor notice that we're missing?"
- "What assumption, if wrong, would invalidate this?"
- "What's the simplest version that might work?"
- "What's the version that would make users genuinely delighted?"

---

## Output Formats

### Idea Clustering

```markdown
## Brainstorm: [Topic]

### Theme 1: [Category]

- Idea A
- Idea B
- Idea C

### Theme 2: [Category]

- Idea D
- Idea E

### Wild Cards (unconventional)

- Idea F
- Idea G

### Questions for Further Exploration

- [Open question 1]
- [Open question 2]
```

### Decision Landscape

```markdown
## Options for [Decision]

### Option 1: [Name]

- Core idea: [brief description]
- Strengths: [list]
- Concerns: [list]
- Open questions: [list]

### Option 2: [Name]

...

### Tensions & Trade-offs

- [Trade-off 1]: [Option A] vs [Option B]
- [Trade-off 2]: ...

### What We Need to Learn

- [Research/validation needed]
```

---

## Anti-Patterns to Avoid

### DON'T

- Jump to solutions before exploring the problem space
- Evaluate ideas during generation phase
- Dismiss "crazy" ideas too quickly
- Let one perspective dominate
- Assume the first framing is correct
- Rush to consensus
- Ignore quiet signals or hesitations

### DO

- Separate divergent (generating) from convergent (evaluating) phases
- Make space for unconventional perspectives
- Question the question itself
- Welcome ideas that make us uncomfortable
- Explore before concluding
- Value quantity before quality (in generation phase)

---

## Handoff to Next Phase

After brainstorming, typical next steps:

1. **Challenger Skill**: Stress-test the best ideas
2. **Deep Research**: Investigate unknowns that emerged
3. **Planning**: Structure implementation of chosen direction
4. **Prototype**: Build quick version to learn more

---

## Prompts for Human Collaboration

When you want to brainstorm together:

```
"I've generated some initial ideas - what resonates with you?"
"What perspective am I missing here?"
"Does any of this spark something different for you?"
"What's your gut reaction before we analyze?"
"Should we explore any of these directions deeper?"
```

---

_Great ideas rarely come from isolated thinking. Let's explore together._
