---
name: deep-research
version: 1.1.0
description: Conducts comprehensive web research like Perplexity. Use when investigating topics, comparing technologies, finding solutions, understanding how things work, or gathering cited information. Produces research reports with sources, explanations, and optional artifacts (docs, scripts, charts).
allowed-tools: WebSearch, WebFetch, Read, Glob, Grep, Task
---

# Deep Research Skill

> **Activated by**: Research questions, "find out about", "how does X work", "compare X vs Y", technical investigation, market research, understanding complex topics
>
> **Purpose**: Provide thorough, well-sourced research with clear explanations that help YOU understand, not just implement

## Worker Briefing

### Purpose

Apply this skill when researching topics, comparing technologies, or gathering cited information from the web.

### Key Patterns

1. **Define before search**: Clarify core question, depth level, and success criteria
2. **Multi-query approach**: Start broad, narrow based on findings, seek opposing viewpoints
3. **Source quality tiers**: Official docs > Expert blogs > Community content
4. **Structured output**: Summary → Key findings → Detailed analysis → Sources

### Completion Checklist

- [ ] Searched at least 3 different queries
- [ ] Cross-referenced claims across sources
- [ ] Cited all sources with URLs
- [ ] Provided structured summary with recommendations
- [ ] Saved findings to artifacts folder (if in multi-agent context)

---

## When This Skill Applies

Activate for:

- Technical research: "How does WebSocket authentication work?"
- Comparative analysis: "Compare Redis vs Memcached for session storage"
- Market research: "What are the main competitors in AI coding assistants?"
- Solution finding: "Find the best approach for rate limiting in Django"
- Concept explanation: "Explain how FAISS similarity search works"
- Trend analysis: "What's the current state of Web3 gaming?"

---

## Research Methodology

### Phase 1: Define & Scope

Before searching, clarify if necessary:

1. **Core Question**: What exactly needs answering?
2. **Depth Level**: Quick lookup, moderate investigation, or deep dive?
3. **Output Needs**: Just information? Code examples? Comparison table?
4. **Success Criteria**: What would a satisfactory answer look like?

### Phase 2: Search Strategy

**Search Patterns**:

```
[topic] + [year] + best practices
[topic] + [framework/language] + implementation
[topic] + vs + [alternative]
[topic] + "production" OR "at scale"
[error message] + [context]
[topic] + site:github.com (for implementations)
[topic] + site:stackoverflow.com (for solutions)
```

**Multi-Query Approach**:

- Start broad, then narrow based on initial findings
- Search for opposing viewpoints to get balanced perspective
- Look for authoritative sources (official docs, known experts)
- Cross-reference information across multiple sources

### Phase 3: Synthesize & Explain

Structure findings as:

```markdown
## Summary

[2-3 sentence answer to the core question]

## Key Findings

1. [Finding with source]
2. [Finding with source]
3. [Finding with source]

## Detailed Analysis

[In-depth explanation with context]

## Practical Recommendations

[Actionable advice based on findings]

## Sources

- [Source 1](url) - [what this source contributed]
- [Source 2](url) - [what this source contributed]
```

### Phase 4: Artifacts (Optional)

Create artifacts when useful:

- **Comparison Tables**: Side-by-side feature/tradeoff analysis
- **Decision Trees**: For complex choices
- **Code Examples**: Demonstrating concepts
- **Architecture Diagrams**: For system design topics
- **Checklists**: For implementation guides
- **Scripts**: For automation or testing

---

## Research Depth Levels

> **Note**: Search counts below are guidelines, not strict limits. Actual research effort varies based on topic complexity, source availability, and how quickly reliable information is found.

### Quick Lookup (2-3 searches)

- Single factual question
- Specific error resolution
- Documentation lookup

### Moderate Investigation (5-8 searches)

- Technology comparison
- Implementation patterns
- Best practices

### Deep Dive (10+ searches)

- Architectural decisions
- Market analysis
- Complex technical topics
- Multiple stakeholder perspectives

---

## Source Quality Assessment

**Tier 1 - Authoritative**:

- Official documentation
- Academic papers
- RFCs and standards
- Core maintainer blog posts

**Tier 2 - Expert**:

- Known expert blogs (e.g., Martin Fowler, Kent Beck)
- Well-established tech blogs (e.g., Netflix, Stripe, Cloudflare engineering)
- High-quality Stack Overflow answers (high votes, accepted)
- Conference talks from recognized speakers

**Tier 3 - Community**:

- Medium articles (verify author credibility)
- Dev.to posts
- Reddit discussions (cross-reference claims)
- Tutorial sites

**Red Flags**:

- No dates or very old content
- No author attribution
- Contradicts official docs without explanation
- SEO-optimized content farms
- AI-generated without verification

---

## Output Templates

### Technology Comparison

```markdown
## [Tech A] vs [Tech B]: [Context]

### Quick Answer

[Recommendation with rationale]

### Comparison Matrix

| Aspect            | Tech A | Tech B |
| ----------------- | ------ | ------ |
| Performance       | ...    | ...    |
| Learning Curve    | ...    | ...    |
| Community/Support | ...    | ...    |
| Cost              | ...    | ...    |
| Best For          | ...    | ...    |

### When to Choose [Tech A]

- [Scenario 1]
- [Scenario 2]

### When to Choose [Tech B]

- [Scenario 1]
- [Scenario 2]

### Sources

...
```

### Implementation Research

````markdown
## How to [Implement X]

### Summary

[Brief overview of the approach]

### Prerequisites

- [Requirement 1]
- [Requirement 2]

### Implementation Steps

1. [Step with explanation]
2. [Step with explanation]

### Code Example

```[language]
[Working code sample]
```
````

### Common Pitfalls

- [Pitfall 1 and how to avoid]
- [Pitfall 2 and how to avoid]

### Sources

...

````

### Concept Explanation

```markdown
## Understanding [Concept]

### In Simple Terms
[Analogy or simplified explanation]

### Technical Details
[Detailed explanation]

### How It Works
[Step-by-step breakdown]

### Real-World Example
[Concrete application]

### Related Concepts
- [Related 1] - [brief connection]
- [Related 2] - [brief connection]

### Sources
...
````

---

## Critical Rules

### DO

- Always cite sources with URLs
- Explain WHY, not just WHAT
- Note when information might be outdated
- Present multiple viewpoints for controversial topics
- Verify claims against official documentation
- Include publication dates when relevant
- Create artifacts when they add value

### DON'T

- Present speculation as fact
- Rely on a single source for important claims
- Skip source quality assessment
- Copy-paste without synthesis
- Ignore contradictory information
- Assume the first result is correct
- Over-research simple questions

---

## Example Research Flow

**Question**: "What's the best way to implement real-time features in Django?"

1. **Define**: Need real-time communication for a Django app (notifications, live updates)

2. **Search**:
   - "Django real-time 2024 best practices"
   - "Django Channels vs Server-Sent Events"
   - "Django WebSocket production"
   - "Django ASGI deployment"

3. **Synthesize**:
   - Django Channels (WebSockets) for bidirectional
   - SSE for server-to-client only
   - Consider infrastructure (Redis, Daphne)

4. **Output**:
   - Comparison table of approaches
   - Recommendation based on use case
   - Basic implementation example
   - Infrastructure considerations

5. **Cite**: All sources with what each contributed

---

## Integration Notes

This skill works well combined with:

- **Code implementation** after research concludes
- **Business skill** for market research context
- **Project-specific skills** for technical decisions in your codebase

Remember: The goal is understanding AND implementation. Always explain enough that the person reading can make informed decisions.
