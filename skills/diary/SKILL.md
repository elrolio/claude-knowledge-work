---
name: diary
description: Capture strategic decisions to decision-logs. Use after important sessions to extract learnable patterns.
keywords: diary, decision, capture, log, pattern, learning, strategic
---

## When to Use

Use `/diary` after sessions involving:
- Strategic decisions (positioning, GTM, competitive response)
- Major deliverables completed
- Stakeholder feedback received
- Pivots or direction changes
- Lessons learned moments

## Quick Start

Just run `/diary` - the skill will:
1. Ask about your strategic session
2. Extract relevant memory types
3. Create structured entry in your decision-logs directory

## Capture Process

### Step 1: Session Context

Ask the user:
```
What strategic work did you just complete?
- Key decision(s) made
- What alternatives were considered
- Confidence level (High/Medium/Low)
```

### Step 2: Extract Memory Types

Based on response, capture relevant types from these 10 (aim for 3-5 per entry):

| Type | Captures | Look For |
|------|----------|----------|
| **Decision** | Choices between alternatives | "We chose X over Y because..." |
| **Insight** | Cross-session discoveries | Market/customer/competitor learnings |
| **Confidence** | Certainty + evidence | "80% confident because validated with..." |
| **Pattern Seed** | Early recurring observations | "This is the 2nd time we..." |
| **Commitment** | Promises needing follow-up | "Will validate by Friday" |
| **Learning** | Technical/strategic discoveries | "Discovered that enterprise buyers..." |
| **Correction** | Stakeholder redirects | "Actually, that's not the right angle" |
| **Cross-Initiative** | Discoveries affecting other work | "From campaign X, applies to project Y" |
| **Workflow Note** | Process deviations | "Skipped analysis because time constraint" |
| **Gap** | Missing information | "Don't have data on SMB buyers" |

### Step 3: Create Entry

Write to a decision-logs directory (e.g., `decision-logs/YYYY-MM-DD-[topic-slug].md`).

**Entry Template:**
```markdown
---
type: decision-log
date_created: YYYY-MM-DD
topic: "[Brief topic description]"
initiative: "[Related initiative if applicable]"
confidence: [High/Medium/Low]
tags:
  - [relevant-tags]
related:
  - "[related docs]"
---

# Decision Log: [Topic]

## Context
[1-2 sentences on what prompted this decision]

## Decision (Memory Type 1)
- **Choice**: [What was decided]
- **Alternatives Considered**: [What else was considered]
- **Rationale**: [Why this choice]
- **Confidence**: [High/Medium/Low] - [brief evidence]

## [Additional Memory Types as relevant]

### Insight
[Cross-session discovery]

### Pattern Seed
- **Observation**: [What you're noticing]
- **Appears in**: [Where seen before]
- **Potential Pattern**: [What to formalize if this recurs]

### Learning
[Technical/strategic discovery and how it applies]

### Gap
- **Missing**: [What information is lacking]
- **Impact**: [Why it matters]
- **Priority**: [How important to fill]

## Next Actions
- [ ] [Any follow-up commitments]

## Pattern Seeds for /reflect
[List observations that might become patterns if they recur 2+ more times]
```

### Step 4: Persist to Memory

After creating the file, ingest to your memory system (if available) with a summary of the decision and key learnings. This ensures the decision is queryable in future `/reflect` and search runs.

## Usage Examples

### After Positioning Decision
```
User: /diary
Assistant: What strategic work did you complete?
User: Made a competitive positioning decision - going with value differentiation over feature parity
Assistant: [Creates entry with Decision, Insight, Learning, Pattern Seed memory types]
```

### After Stakeholder Feedback
```
User: /diary
Assistant: What strategic work did you complete?
User: Got pushback from Finance on the TAM model - had to reframe with penetration math
Assistant: [Creates entry with Correction, Learning, Pattern Seed memory types]
```

### Quick Capture Mode
```
User: /diary quick
```
Skip questions - just capture the last discussed strategic decision with minimal prompting.

## Integration

- **Feeds into**: `/reflect` (pattern analysis) and monthly synthesis
- **Pattern lifecycle**: 1st appearance -> Pattern Seed, 2nd -> Emerging, 3rd+ -> Strong (formalize)

---

*Decision-logs feed continuous improvement: Decisions -> Patterns -> Skills -> Better Decisions*
