---
name: workflow-review
description: Stakes-calibrated review orchestration. Determines review depth based on document stakes level (low/medium/high) and applies appropriate validation rigor.
keywords: review, validation, stakes, quality, editing, checklist, rigor
---

## Purpose

Not all documents need the same review rigor. This skill determines the appropriate review depth based on stakes level and orchestrates the right validation steps.

## Stakes Classification

Determine review rigor upfront. When unclear, ask: "What's the stakes level?"

### Low Stakes
Internal updates, meeting notes, working drafts, routine status.

**Review: Quick Sweep (2-3 min)**
- [ ] Key facts accurate
- [ ] No sensitive information exposed
- [ ] Tone appropriate for audience
- [ ] Action items clear
- [ ] No obvious errors

**Skills needed**: Minimal editing, no multi-pass review.

### Medium Stakes
Campaign briefs, positioning drafts, competitive analyses, one-pagers for peer review.

**Review: Business Sweeps (10-15 min)**
1. **Clarity sweep**: Is every sentence clear on first read?
2. **Evidence sweep**: Are claims supported? Sources cited?
3. **Structure sweep**: Does the document flow logically?
4. **Audience sweep**: Is tone and detail right for the reader?
5. **Action sweep**: Are next steps clear and assigned?

**Skills needed**: Clarity editing (business mode), accuracy check on key claims.

### High Stakes
Executive one-pagers, finance-reviewed docs, customer-facing positioning, major strategic recommendations.

**Review: Full Battery (30+ min)**
1. **Clarity editing** (all 7 sweeps - filler, structure, precision, flow, tone, jargon, action)
2. **Strategic interview** (validation phase - challenge assumptions, probe evidence)
3. **Accuracy validation** (verify all quantitative claims, check sources)
4. **Sensitivity scan** (check for competitive leaks, internal-only info, HR concerns)
5. **Stakeholder lens** (read as each key stakeholder - what questions would they ask?)
6. **Logic chain** (does each conclusion follow from its premises?)
7. **Specificity check** (eliminate vague language, quantify where possible)

**Skills needed**: Full editing pipeline, strategic interview validation, accuracy check.

## Auto-Detect Signals

Use these signals to auto-classify when the user doesn't specify:

| Signal | Stakes Level |
|--------|-------------|
| Finance audience | High |
| CEO/VP in stakeholders | High |
| Customer-facing | High |
| Board presentation | High |
| Cross-functional distribution | Medium+ |
| Campaign brief | Medium |
| Competitive analysis | Medium |
| Internal working doc | Low |
| Slack message draft | Low |
| Meeting notes | Low |

## Execution Protocol

### Step 1: Classify Stakes

Either auto-detect from context or ask:
```
"What's the stakes level for this document?"
Options: Low (internal/draft) | Medium (peer review) | High (exec/customer-facing)
```

### Step 2: Run Appropriate Review

**Low Stakes:**
```
Run Quick Sweep checklist (5 items).
Report: "Quick sweep complete. [N] items flagged."
```

**Medium Stakes:**
```
Run 5 Business Sweeps sequentially.
For each sweep, report findings before proceeding.
Offer to fix issues or just flag them.
```

**High Stakes:**
```
Run Full Battery (7 steps).
After each step, summarize findings.
Maintain a running issues list.
At end, present consolidated review with severity ratings.
```

### Step 3: Consolidated Report

For Medium and High stakes, produce:

```markdown
## Review Report: [Document Name]
**Stakes Level**: [Low/Medium/High]
**Review Type**: [Quick Sweep / Business Sweeps / Full Battery]

### Issues Found

#### Critical (must fix before sharing)
- [Issue with location and suggested fix]

#### Important (should fix)
- [Issue with location and suggested fix]

#### Minor (nice to fix)
- [Issue with location and suggested fix]

### Strengths
- [What's working well - reinforce good patterns]

### Recommendation
[Ship as-is / Fix critical items then ship / Needs significant rework]
```

### Step 4: Compound Phase (High Stakes Only)

For high-stakes reviews, trigger compound extraction:
- What review patterns emerged?
- What issues recurred from previous reviews?
- What should the author do differently next time?

## Review Principles

1. **Proportional effort**: Don't over-review low-stakes docs or under-review high-stakes ones.
2. **Fix, don't just flag**: When possible, suggest the specific fix, not just the problem.
3. **Strengths matter**: Always note what's working well -- it reinforces good patterns.
4. **Stakeholder empathy**: For high-stakes, literally read as each stakeholder and anticipate their questions.
5. **Evidence first**: Claims need sources. Numbers need calculations. Assertions need proof.

## Integration with Other Skills

| Review Step | Skill Used |
|------------|-----------|
| Clarity editing | `/clarity` or clarity-reviewer agent |
| Strategic validation | `/strategic-interview` |
| Accuracy check | accuracy-validation methodology |
| Sensitivity scan | sensitivity-scanner agent |
| Assumption challenge | devil-advocate agent |

## Common Review Mistakes

- **Under-classifying stakes**: Treating an exec one-pager as medium stakes
- **Over-reviewing**: Running full battery on a Slack message draft
- **Skipping compound**: Not extracting learnings after high-stakes reviews
- **Fix fatigue**: Flagging 50 issues when 5 are critical -- prioritize
- **Missing audience**: Reviewing for accuracy but not for audience comprehension

---

*The right amount of review is proportional to the consequences of getting it wrong. Measure twice for high stakes, glance once for low.*
