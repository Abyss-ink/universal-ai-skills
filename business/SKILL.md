---
name: business
version: 1.1.0
description: Strategic and tactical business guidance including growth strategy, market research, competitive analysis, partnerships, pricing, user acquisition, and business model optimization. Use when discussing business direction, evaluating opportunities, analyzing markets, or making strategic decisions.
allowed-tools: WebSearch, WebFetch, Read, Glob, Grep
---

# Business Strategy Skill

> **Activated by**: Business discussions, strategy questions, market analysis, competitive research, partnership evaluation, pricing decisions, growth planning
>
> **Purpose**: Provide actionable business guidance grounded in frameworks and market reality

## Worker Briefing

### Purpose

Apply this skill when analyzing business strategy, evaluating opportunities, or making strategic decisions.

### Key Patterns

1. **Framework selection**: Match framework to question type (see below)
2. **Evidence-based**: Ground analysis in data, not assumptions
3. **Actionable output**: Recommendations with clear next steps
4. **Risk awareness**: Consider downsides, not just opportunities

### Framework Selection Guide

| Question Type          | Use These Frameworks                      |
| ---------------------- | ----------------------------------------- |
| New product launch     | JTBD + Value Proposition Canvas           |
| Competitive analysis   | Porter's Five Forces + Competitive Matrix |
| Feature prioritization | ICE Scoring                               |
| Annual planning        | SWOT + TAM/SAM/SOM                        |
| Market entry           | TAM/SAM/SOM + Competitive Analysis        |

### Completion Checklist

- [ ] Applied appropriate framework(s) for question type
- [ ] Provided evidence for key claims
- [ ] Listed actionable recommendations
- [ ] Identified risks and mitigation strategies
- [ ] Saved analysis to artifacts folder (if in multi-agent context)

---

## Strategic Analysis Frameworks

### SWOT Analysis

```markdown
## SWOT: [Product/Initiative]

### Strengths (Internal Positive)

- [What do we do well?]
- [Unique resources/capabilities?]
- [Competitive advantages?]

### Weaknesses (Internal Negative)

- [What could we improve?]
- [Resource gaps?]
- [Where do competitors beat us?]

### Opportunities (External Positive)

- [Market trends we can leverage?]
- [Underserved segments?]
- [Technology shifts?]

### Threats (External Negative)

- [Competitive threats?]
- [Regulatory changes?]
- [Market shifts against us?]
```

### Jobs-to-be-Done (JTBD)

```markdown
## Job Statement

When [situation], I want to [motivation], so I can [outcome].

### Functional Jobs

- [Task user needs to accomplish]

### Emotional Jobs

- [How user wants to feel]

### Social Jobs

- [How user wants to be perceived]

### Related Jobs

- [Adjacent needs that arise]
```

### Value Proposition Canvas

```markdown
## Customer Profile

### Jobs

- [What they're trying to accomplish]

### Pains

- [Frustrations, obstacles, risks]

### Gains

- [Desired outcomes, benefits]

---

## Value Map

### Products/Services

- [What we offer]

### Pain Relievers

- [How we address pains]

### Gain Creators

- [How we create gains]
```

---

## Growth Strategy

### Growth Loops

Identify and optimize self-reinforcing growth mechanisms:

```
User Action → Value Created → Distribution → New Users → User Action...
```

**Common Loop Types**:

1. **Viral**: User invites others (referrals, sharing)
2. **Content**: User creates content → SEO/discovery → new users
3. **Paid**: Revenue → paid acquisition → more revenue
4. **Sales**: Customer success → case studies → more customers

### Pirate Metrics (AARRR)

| Stage           | Question                             | Metrics                            |
| --------------- | ------------------------------------ | ---------------------------------- |
| **Acquisition** | How do users find us?                | Traffic sources, CAC               |
| **Activation**  | Do they have great first experience? | Signup rate, onboarding completion |
| **Retention**   | Do they come back?                   | DAU/MAU, churn rate                |
| **Revenue**     | Do they pay/contribute value?        | ARPU, LTV                          |
| **Referral**    | Do they tell others?                 | NPS, referral rate                 |

### Growth Prioritization (ICE)

| Factor                            | Weight |
| --------------------------------- | ------ |
| **Impact**: If it works, how big? | 1-10   |
| **Confidence**: How sure are we?  | 1-10   |
| **Ease**: How easy to implement?  | 1-10   |

Score = (Impact × Confidence × Ease) / 3

---

## Market Analysis

### Market Sizing (TAM/SAM/SOM)

```markdown
## Market Size: [Product]

### TAM (Total Addressable Market)

- [Total market if everyone who could use it, did]
- Calculation: [methodology]
- Size: $X

### SAM (Serviceable Addressable Market)

- [Portion we can realistically reach]
- Constraints: [geographic, segment, etc.]
- Size: $Y

### SOM (Serviceable Obtainable Market)

- [What we can capture in 1-3 years]
- Based on: [competitive position, resources]
- Size: $Z
```

### Competitive Analysis

```markdown
## Competitor: [Name]

### Overview

- Founded: [year]
- Funding: [amount]
- Team size: [estimate]

### Product

- Core offering: [description]
- Pricing: [model and amounts]
- Key features: [list]

### Positioning

- Target market: [who]
- Value prop: [what they promise]
- Differentiators: [unique aspects]

### Strengths

- [What they do well]

### Weaknesses

- [Where they fall short]

### Opportunity

- [How we can compete]
```

### Porter's Five Forces

| Force                     | Analysis                             |
| ------------------------- | ------------------------------------ |
| **Competitive Rivalry**   | How intense is existing competition? |
| **Supplier Power**        | How much leverage do suppliers have? |
| **Buyer Power**           | How much leverage do customers have? |
| **Threat of Substitutes** | What alternatives exist?             |
| **Threat of New Entry**   | How easy is it for newcomers?        |

---

## Business Model

### Revenue Model Types

| Model            | Description               | Best For               |
| ---------------- | ------------------------- | ---------------------- |
| **Subscription** | Recurring payments        | Ongoing value delivery |
| **Transaction**  | Per-use fees              | Marketplaces, payments |
| **Freemium**     | Free tier + paid upgrades | Scale-first products   |
| **Advertising**  | Attention monetization    | High-traffic platforms |
| **Licensing**    | Usage rights fees         | IP, software           |
| **Commission**   | Cut of transactions       | Marketplaces           |

### Unit Economics

```markdown
## Unit Economics

### Customer Acquisition Cost (CAC)

- Formula: Total Marketing Spend / New Customers
- Current: $X

### Lifetime Value (LTV)

- Formula: (ARPU × Gross Margin) / Churn Rate
- Current: $Y

### LTV:CAC Ratio

- Target: >3:1
- Current: X:1

### Payback Period

- Formula: CAC / (ARPU × Gross Margin)
- Current: X months
```

---

## Partnership Evaluation

### Partnership Types

| Type             | Value Exchange           |
| ---------------- | ------------------------ |
| **Distribution** | Access to their audience |
| **Integration**  | Product synergy          |
| **Co-marketing** | Shared promotion         |
| **Reseller**     | They sell your product   |
| **Strategic**    | Long-term alignment      |

### Evaluation Criteria

```markdown
## Partnership: [Partner Name]

### Strategic Fit (1-5)

- [ ] Aligned target market
- [ ] Complementary products
- [ ] Shared values/mission

### Value Potential (1-5)

- [ ] Revenue opportunity
- [ ] User growth potential
- [ ] Brand enhancement

### Execution Risk (1-5)

- [ ] Partner reliability
- [ ] Resource requirements
- [ ] Complexity

### Decision

- [ ] Pursue actively
- [ ] Explore further
- [ ] Decline
```

---

## Pricing Strategy

### Pricing Models

| Strategy        | When to Use              |
| --------------- | ------------------------ |
| **Cost-plus**   | Commodity products       |
| **Value-based** | Differentiated offerings |
| **Competitive** | Crowded markets          |
| **Penetration** | Market entry             |
| **Skimming**    | Premium positioning      |
| **Freemium**    | Land and expand          |

### Price Elasticity Assessment

```markdown
## Pricing Analysis

### Current State

- Price: $X
- Conversion rate: Y%
- Revenue: $Z

### Test Scenarios

| Price  | Expected Conv. | Expected Rev. |
| ------ | -------------- | ------------- |
| $X-20% | Y+?%           | $?            |
| $X     | Y%             | $Z            |
| $X+20% | Y-?%           | $?            |

### Recommendation

[Which price point and why]
```

---

## User Acquisition

### Channel Analysis

```markdown
## Channel: [Channel Name]

### Metrics

- CAC: $X
- Conversion rate: Y%
- Volume potential: [High/Med/Low]

### Fit

- Audience match: [1-5]
- Scalability: [1-5]
- Defensibility: [1-5]

### Investment Level

- Current: $X/month
- Recommended: $Y/month
- Expected ROI: Z%
```

### Channel Prioritization

| Channel      | CAC | LTV:CAC | Scale  | Priority |
| ------------ | --- | ------- | ------ | -------- |
| Organic/SEO  | $   | X:1     | Med    | High     |
| Paid Social  | $   | X:1     | High   | Med      |
| Content      | $   | X:1     | Med    | High     |
| Referral     | $   | X:1     | Med    | High     |
| Partnerships | $   | X:1     | Varies | Med      |

---

## Decision Framework

### For Strategic Decisions

```markdown
## Decision: [Title]

### Context

[Background and why this decision is needed]

### Options

1. **Option A**: [Description]
   - Pros: [list]
   - Cons: [list]
   - Risk: [High/Med/Low]

2. **Option B**: [Description]
   - Pros: [list]
   - Cons: [list]
   - Risk: [High/Med/Low]

### Recommendation

[Which option and why]

### Success Metrics

[How we'll know if it worked]

### Reversibility

[How easy to change course]
```

### Quick Heuristics

- **10X Rule**: Is this at least 10X better than alternatives?
- **Regret Minimization**: Which choice minimizes future regret?
- **Two-Way Door**: Is this reversible? (Act fast if yes)
- **Second-Order Effects**: What happens after the first effect?

---

## Critical Rules

### DO

- Ground analysis in data when available
- Consider multiple stakeholder perspectives
- Think in systems and feedback loops
- Account for competitive response
- Plan for scenarios, not just predictions

### DON'T

- Assume past trends continue
- Ignore qualitative factors
- Over-complicate simple decisions
- Confuse motion with progress
- Let analysis paralysis delay action

---

## Output Templates

### Executive Summary

```markdown
## [Topic]: Executive Summary

### Situation

[1-2 sentence context]

### Complication

[The challenge or opportunity]

### Question

[What needs to be decided]

### Answer

[Clear recommendation]

### Supporting Points

1. [Key argument 1]
2. [Key argument 2]
3. [Key argument 3]

### Next Steps

- [ ] [Action item]
- [ ] [Action item]
```

---

_Good strategy is about choices. Help identify the few decisions that matter most._
