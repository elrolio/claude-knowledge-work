---
name: workflow-compound
description: Orchestrate the compound learning phase after significant work. Extract patterns, templates, preferences, and failures into atomic insight files for continuous improvement.
keywords: compound, learning, patterns, templates, preferences, failures, insights, extraction
---

## Purpose

After completing significant work, extract reusable learnings into atomic insight files. This is the engine of continuous improvement -- every completed deliverable becomes fuel for better future work.

## When to Use

- After completing high-stakes deliverables
- After using the same skill 3+ times on similar work
- When the user corrects output or provides strong feedback
- At session close for sessions with substantial work product
- When a skill produced unexpected results or missed edge cases

## Four Extraction Types

### 1. Patterns
What approach worked? What would we reuse?

**Look for:**
- Structural approaches that produced strong results
- Question sequences that unlocked insights
- Research strategies that found the right information quickly
- Communication approaches that landed well with stakeholders

### 2. Templates
Did we produce a reusable structure?

**Look for:**
- Document structures that could be parameterized
- Repeatable analysis frameworks
- Presentation formats that work for specific audiences
- Decision frameworks with clear criteria

### 3. Preferences
What style/tone/format choices did the user reinforce or correct?

**Look for:**
- Explicit corrections ("don't do X, do Y instead")
- Repeated adjustments to tone, length, or detail level
- Format preferences (tables vs. prose, bullets vs. paragraphs)
- Communication style preferences (direct vs. diplomatic)

### 4. Failures
What went wrong? Why? How to prevent next time?

**Look for:**
- Approaches that had to be redone
- Assumptions that proved wrong
- Skills or tools used incorrectly
- Missing context that caused rework

## Execution Protocol

### Step 1: Identify Extraction Candidates

Review the session for significant work products. For each, ask:
- Did this produce a reusable pattern?
- Did we create a structure worth templating?
- Did the user correct or reinforce a preference?
- Did something fail that we should document?

### Step 2: Draft Insight Files

Create one file per insight. Use this format:

```yaml
---
type: pattern | template | preference | failure
skill: [skill-name-that-produced-this]
category: [subcategory]
date: YYYY-MM-DD
project: [project-name]
takeaway: "One sentence -- the searchable summary"
tags: [tag1, tag2]
---
```

Body structure:
```markdown
## Evidence
[What happened that produced this insight. Specific examples from the session.]

## Application
[When and how to apply this insight in future work. Be concrete.]
```

### Step 3: Write Files

Save to `insights/[skill-name]/` directory. One insight per file.

**File naming**: `YYYY-MM-DD-[brief-slug].md`

### Step 4: Update Skill Files (Optional)

If a skill produced the insight, consider appending the learning to the skill's own guidance:
- Add to "Observed Patterns" or "Lessons Learned" sections
- Update default parameters based on what worked
- Add edge cases discovered during real use

### Step 5: Persist to Memory

If a memory system is available, ingest a summary of extracted insights with compound-tagged metadata.

## Quality Standards

### Good Insights
- Specific enough to act on next time
- Include evidence from the actual session
- Clearly state when the insight applies
- One insight per file (atomic, searchable)

### Bad Insights
- Too vague to act on ("be more specific")
- No evidence or context
- Multiple unrelated learnings in one file
- Duplicate of an existing insight

## Precedent Search

Before extracting, search for existing insights in `insights/[skill-name]/` to avoid duplicates. If a similar insight exists, update it with new evidence rather than creating a new file.

## Integration

- **Triggered by**: Session close, high-stakes deliverable completion, skill feedback
- **Feeds into**: `/reflect` (pattern analysis), skill improvement, memory system
- **Related skills**: `/diary` (decision capture), `/reflect` (cross-session patterns)

## Example Extraction

### Pattern Example
```yaml
---
type: pattern
skill: strategic-interview
category: questioning
date: 2025-12-15
project: enterprise-expansion
takeaway: "Model-first questioning (constraints before strategy) prevents 40% rework"
tags: [questioning, strategic-review, efficiency]
---

## Evidence
In the enterprise expansion one-pager review, starting with constraint mapping
(budget, timeline, team capacity) before questioning the strategy itself revealed
that 3 of 5 recommendations were infeasible given Q1 budget. Caught this in
round 1 instead of round 4.

## Application
Always start strategic-interview with Problem Model Definition phase.
Map stakeholders, constraints, and capabilities BEFORE challenging the strategy.
This prevents validating a strategy that can't be executed.
```

### Failure Example
```yaml
---
type: failure
skill: competitive-analysis
category: methodology
date: 2025-12-20
project: competitor-response
takeaway: "Feature-only competitive analysis misses business model differentiation"
tags: [competitive, methodology, blind-spot]
---

## Evidence
Competitive analysis of 3 competitors focused entirely on feature comparison.
Stakeholder feedback: "You missed that Competitor B's freemium model is the real
threat, not their feature set." Had to redo analysis with business model layer.

## Application
Always include business model analysis alongside feature comparison in competitive
work. Check: pricing model, distribution strategy, partnership ecosystem, not just
product capabilities.
```

---

*The compound phase turns every deliverable into accumulated advantage. Skills that learn from real use outperform static instructions.*
