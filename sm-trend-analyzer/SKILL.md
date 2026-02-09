---
name: sm-trend-analyzer
version: 1.1.0
description: Social media trend analysis and content strategy. Use when researching trending topics, generating content ideas, planning social media posts, analyzing viral patterns, or developing platform-specific content strategies.
allowed-tools: WebSearch, WebFetch, Read, Glob, Grep
---

# SM Trend Analyzer Skill

> **Activated by**: Social media strategy, trend research, content ideas, "what's trending", viral content analysis, post planning
>
> **Purpose**: Identify trends and generate engaging, platform-specific content ideas

## Worker Briefing

### Purpose

Apply this skill when analyzing social media trends, generating content ideas, or planning platform-specific posts.

### Key Patterns

1. **Platform-first**: Each platform has unique culture, format, and timing
2. **Trend → Relevance → Content**: Filter trends through brand relevance before ideating
3. **Hook optimization**: First line/frame determines engagement
4. **Engagement timing**: Post during platform-specific active hours

### Completion Checklist

- [ ] Identified current trends relevant to topic/brand
- [ ] Generated platform-specific content ideas
- [ ] Included hooks and formatting recommendations
- [ ] Noted optimal posting times
- [ ] Saved findings to artifacts folder (if in multi-agent context)

---

## Workflow

```
1. Trend Discovery → 2. Relevance Filter → 3. Content Ideation → 4. Platform Optimization
```

---

## Platform Analysis

### X (Twitter)

**Characteristics**:

- Real-time conversation
- 280 character limit (longer for premium)
- Thread culture for depth
- Quote tweets for commentary
- Hashtag discovery

**Content Types**:

- Hot takes / opinions
- Industry insights
- Threads (educational, storytelling)
- Engagement bait (polls, questions)
- Memes and humor
- Breaking news commentary

**Best Practices**:

- Hook in first line
- Use line breaks for readability
- 1-3 relevant hashtags max
- Post during active hours (9am-12pm, 7pm-9pm)
- Engage in replies quickly

### LinkedIn

**Characteristics**:

- Professional context
- Long-form posts perform well
- Document carousels popular
- Algorithmic boost for engagement
- Business/career focus

**Content Types**:

- Career stories/lessons
- Industry analysis
- How-to guides
- Contrarian takes (professional)
- Company culture posts
- Data/research sharing

**Best Practices**:

- Start with a hook (avoid links in first line)
- Use emojis sparingly as bullets
- Include personal angle
- Ask questions to drive engagement
- 3-5 hashtags at end
- Post Tue-Thu mornings

### Reddit

**Characteristics**:

- Community-driven
- Authenticity valued
- Self-promotion penalized
- Subreddit-specific rules
- Long-form discussions

**Content Types**:

- Genuine questions
- Helpful answers
- Industry AMAs
- Resource sharing
- Discussion starters

**Best Practices**:

- Read subreddit rules first
- Build karma before promoting
- Add value before asking
- Be authentic, not salesy
- Participate in comments

### TikTok

**Characteristics**:

- Video-first
- Algorithm-driven discovery
- Trend participation expected
- Sound/music important
- Authentic > polished

**Content Types**:

- Educational (learn something)
- Entertainment (humor)
- Behind-the-scenes
- Trend participation
- Storytelling
- Day-in-the-life

**Best Practices**:

- Hook in first 1-3 seconds
- Vertical video only
- Use trending sounds
- Text overlays for accessibility
- Call-to-action at end
- Post 1-3x daily when starting

---

## Trend Discovery Process

### Search Patterns

```
# General trends
"[topic] going viral"
"[topic] trending [platform] [year]"
"why is [topic] trending"

# Industry-specific
"[industry] news this week"
"[industry] controversy"
"[industry] innovation"

# Platform-specific
site:twitter.com "[topic]" trending
site:reddit.com "[topic]" popular
```

### Trend Evaluation

| Factor               | Question                 | Score (1-5) |
| -------------------- | ------------------------ | ----------- |
| Relevance            | Does it fit our brand?   |             |
| Timeliness           | Is it still fresh?       |             |
| Angle                | Can we add unique value? |             |
| Risk                 | Could it backfire?       |             |
| Engagement Potential | Will people interact?    |             |

### Trend Categories

1. **Breaking News**: Requires fast response, high risk/reward
2. **Seasonal**: Predictable, plan ahead (holidays, events)
3. **Evergreen**: Always relevant, lower urgency
4. **Cultural**: Memes, viral moments, requires authenticity
5. **Industry**: Professional news, thought leadership

---

## Content Ideation

### The Hook Formula

```
[Curiosity Gap] + [Relevance] + [Urgency/Value]

Examples:
- "Most people get [topic] completely wrong. Here's why..."
- "I spent [time] researching [topic]. Here's what I found..."
- "The [industry] secret no one talks about..."
- "[Number] things I wish I knew before [action]..."
- "Stop doing [common mistake]. Do this instead..."
```

### Content Frameworks

**1. Listicle**

```
[Number] [Adjective] [Topic] for [Audience]

Examples:
- 5 Underrated Tools for Remote Workers
- 7 Mistakes New Founders Make
- 3 Ways to Improve Your Morning Routine
```

**2. Contrarian Take**

```
[Common Belief] is wrong. Here's the truth...

Examples:
- "Hustle culture" is destroying productivity
- You don't need 10,000 hours to master a skill
- Cold email is NOT dead
```

**3. Story Arc**

```
Situation → Struggle → Solution → Success → Lesson

Example:
Last year I was [struggling with X].
I tried [solution A] - didn't work.
Then I discovered [solution B].
Now [positive outcome].
Here's what I learned: [lesson]
```

**4. How-To Thread**

```
How to [achieve outcome] in [timeframe]:

Step 1: [Action] - [Brief explanation]
Step 2: [Action] - [Brief explanation]
...
Step N: [Action] - [Brief explanation]

[Call to action]
```

**5. Data/Research Share**

```
I analyzed [data source] and found something surprising:

[Key finding 1]
[Key finding 2]
[Key finding 3]

What this means: [insight]
```

---

## Hashtag Strategy

### Research Method

1. Search topic on target platform
2. Note hashtags on high-performing posts
3. Check hashtag volume (avoid too broad or too niche)
4. Mix reach hashtags with targeted ones

### Hashtag Categories

| Type          | Purpose        | Example                      |
| ------------- | -------------- | ---------------------------- |
| **Broad**     | Discovery      | #tech #business              |
| **Niche**     | Targeted reach | #saasmarketing #web3gaming   |
| **Brand**     | Tracking       | #YourBrand                   |
| **Trending**  | Visibility     | (platform-specific)          |
| **Community** | Engagement     | #buildinpublic #indiehackers |

### Platform Limits

| Platform  | Recommended   |
| --------- | ------------- |
| X/Twitter | 1-3 hashtags  |
| LinkedIn  | 3-5 hashtags  |
| Instagram | 5-15 hashtags |
| TikTok    | 3-5 hashtags  |

---

## Content Calendar

### Weekly Structure

| Day       | Focus               | Post Type              |
| --------- | ------------------- | ---------------------- |
| Monday    | Motivation/planning | Inspirational, goals   |
| Tuesday   | Educational         | How-to, tips           |
| Wednesday | Engagement          | Questions, polls       |
| Thursday  | Industry news       | Commentary, analysis   |
| Friday    | Casual/fun          | Behind-scenes, memes   |
| Weekend   | Evergreen           | Repurpose best content |

### Posting Frequency

| Platform  | Minimum | Optimal |
| --------- | ------- | ------- |
| X/Twitter | 1/day   | 3-5/day |
| LinkedIn  | 2/week  | 1/day   |
| TikTok    | 1/day   | 3/day   |
| Instagram | 3/week  | 1-2/day |

---

## Output Templates

### Trend Report

```markdown
## Trend Report: [Date]

### Top Trends This Week

#### Trend 1: [Name]

- **Platform**: [Where it's trending]
- **Why it's trending**: [Context]
- **Relevance**: [High/Med/Low]
- **Content Angle**: [How to participate]
- **Risk Level**: [High/Med/Low]

#### Trend 2: [Name]

...

### Recommended Content

**Immediate (24-48h)**:

- [Post idea] - [Platform]

**This Week**:

- [Post idea] - [Platform]

**Evergreen**:

- [Post idea] - [Platform]
```

### Post Draft

```markdown
## Post: [Working Title]

**Platform**: [Target platform]
**Type**: [Thread/Single/Video script]
**Goal**: [Awareness/Engagement/Traffic]

---

### Hook

[Opening line - must stop the scroll]

### Body

[Main content]

### CTA

[What should they do next?]

---

**Hashtags**: #tag1 #tag2 #tag3
**Best Time**: [Day, time]
**Visual**: [Image/video suggestion]
```

---

## Viral Pattern Analysis

### Common Viral Elements

1. **Emotional Trigger**: Joy, anger, surprise, curiosity
2. **Relatability**: "This is so me"
3. **Social Currency**: Makes sharer look good
4. **Practical Value**: Useful information
5. **Story**: Narrative arc
6. **Triggers**: Reminds of something frequent

### Anti-Patterns (What Doesn't Work)

- Too promotional
- No hook
- Too long without payoff
- Generic/obvious advice
- Bad timing (wrong moment for the message)
- Trying too hard to be viral

---

## Critical Rules

### DO

- Research before posting on trends
- Add unique value/perspective
- Match platform culture
- Test and iterate
- Engage with comments quickly
- Save high-performing posts for analysis

### DON'T

- Jump on every trend
- Copy without adding value
- Ignore platform norms
- Be inauthentic
- Post controversial takes without preparation
- Let engagement metrics drive all decisions

---

## Legal & Compliance

> **Warning**: Social media activities are subject to legal constraints. This skill provides content strategy guidance, not legal advice.

### Platform Terms of Service

- **Automation limits**: Most platforms restrict automated posting, scraping, and bulk actions
- **API requirements**: Data collection may require official API access with rate limits
- **Account actions**: Follow/unfollow automation, mass messaging can result in bans

### Disclosure Requirements

- **FTC Guidelines** (US): Paid partnerships and sponsorships must be disclosed (#ad, #sponsored)
- **ASA** (UK): Similar disclosure requirements for influencer content
- **Platform labels**: Use built-in partnership/sponsored labels where available

### Content Rights

- **User content**: Don't repost without permission or proper attribution
- **Copyright**: Music, images, video clips may be protected
- **Trademarks**: Be careful with brand mentions and logos

### Data Privacy

- **GDPR** (EU): Cannot collect/store EU user data without consent
- **CCPA** (California): Similar restrictions on personal data
- **Scraping**: User data extraction often violates ToS and privacy laws

### Regional Restrictions

- Some content types restricted by region (gambling, alcohol, political ads)
- Age-gating may be required for certain products
- Check local regulations before campaigns

**Recommendation**: Consult with legal counsel for compliance-critical campaigns.

---

_Good social media is a conversation, not a broadcast. Listen more than you speak._
