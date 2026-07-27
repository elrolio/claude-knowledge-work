---
name: accuracy-validation
description: Verify factual correctness, internal consistency, and claim attribution in a document. Use when checking data claims, citations, or whether numbers in a draft agree with their sources.
---

# Accuracy Validation Skill

**Purpose**: Ensure factual correctness, internal consistency, and claim verification in documents

## When to Use This Skill

- Validating claims against source documents
- Checking data accuracy and metric consistency
- Verifying cross-references and citations
- Ensuring internal document consistency
- Flagging unsupported assertions

## Core Accuracy Principles

### 1. Claim Verification

**Every Claim Needs Evidence**:
```
Claim Categories:
- Performance Claims: "Conversion rate is 3.2%"
- Comparative Claims: "30% faster than competitors"
- Customer Claims: "Users save 10 hours per week"
- Competitive Claims: "Leading AI video editor"
- Strategic Claims: "This will increase ARR by $500K"

Verification Requirements:
- Data claims → Source data/analytics
- Customer claims → Customer interviews/surveys
- Competitive claims → Competitive intelligence
- Strategic claims → Business case/model
```

**Validation Protocol**:
```
✅ Supported: "Conversion rate improved 30% (from 2.1% to 2.7%)"
   Source: Performance dashboard, August 2025 data

❌ Unsupported: "Significant improvement in conversion"
   Issue: Vague claim without data

⚠️ Needs Verification: "Users save 10 hours per week"
   Flag: Check if this is measured data or marketing claim
```

### 2. Data Consistency Checking

**Cross-Reference Validation**:
```
Common Inconsistencies:
- Different numbers for same metric in different sections
- Date ranges that don't align across document
- Percentages that don't match underlying data
- Contradictory claims in different sections
```

**Consistency Check Process**:
1. Extract all numerical claims
2. Verify same metric has same value throughout
3. Check percentage calculations (do they add to 100%?)
4. Validate date ranges and timelines align
5. Ensure comparative claims use same baseline

**Example**:
```
Section 1: "Q3 revenue was $2.5M"
Section 3: "Q3 saw $2.7M in revenue"

❌ Inconsistency detected
Action: Verify correct figure and update both sections
```

### 3. Internal Logic Validation

**Logical Consistency Requirements**:
```
Claim A: "We're targeting enterprise customers"
Claim B: "Our pricing is optimized for individuals"

❌ Logical inconsistency
Question: Which is accurate? Both? Is there missing context?
```

**Argument Coherence**:
- Do conclusions follow from premises?
- Are there logical leaps or missing steps?
- Do recommendations align with analysis?
- Are there contradictory strategic directions?

### 4. Source Attribution

**Citation Requirements**:
```
External Claims:
- "Gartner reports that..." → Verify Gartner actually said this
- "Studies show..." → Which studies? Link them
- "Industry standard..." → Cite source of standard

Internal Claims:
- "Our research indicates..." → Reference specific research
- "Performance data shows..." → Link to dashboard/report
- "Customer feedback reveals..." → Cite feedback source
```

**Attribution Standards**:
- Specific sources > vague attribution
- Recent sources > outdated data
- Primary sources > secondary/tertiary
- Named sources > anonymous "studies"

### 5. Assumption Flagging

**Identify Unstated Assumptions**:
```
Stated Claim: "If we launch this product, ARR will increase $500K"

Hidden Assumptions:
- Market demand exists at this level
- No competitive response
- Product quality meets expectations
- Pricing model is correct
- Sales capacity can handle volume

Action: Either:
A) Validate assumptions with evidence
B) State assumptions explicitly
C) Hedge claim appropriately
```

## Accuracy Validation Protocol

### Pass 1: Claim Inventory
1. Extract all factual claims (data, performance, competitive, customer)
2. Categorize by claim type and verification requirement
3. Identify high-stakes claims needing strongest evidence

### Pass 2: Evidence Matching
1. Match each claim to supporting evidence
2. Verify data accuracy against source documents
3. Check calculations and percentages
4. Flag unsupported or weakly supported claims

### Pass 3: Consistency Check
1. Verify same metrics have same values throughout
2. Check timeline and date range consistency
3. Validate logical coherence across sections
4. Ensure recommendations align with analysis

### Pass 4: Attribution Verification
1. Verify external citations are accurate
2. Add missing source attributions
3. Upgrade vague attributions to specific
4. Link to source documents where possible

## Decision Tree Documentation

Document accuracy validation decisions:

### Claim Verification Decisions
```
Claim: "Users save 10 hours per week"
- Evidence Search: Checked customer interviews, product data
- Found: 3 customer quotes mentioning time savings (ranges: 5-15 hours)
- Decision: Changed to "Users report saving 5-15 hours per week"
- Rationale: More accurate range, supported by evidence
- Tradeoff: Less punchy, more honest
```

### Consistency Resolution
```
Inconsistency: Q3 revenue stated as both $2.5M and $2.7M
- Investigation: Checked source documents
- Finding: $2.7M is correct (includes late invoices)
- Decision: Updated all references to $2.7M
- Added Note: "(including $200K in late Q3 invoices)"
```

### Assumption Handling
```
Strategic Claim: "New product will capture 20% market share"
- Assumption Detection: Assumes specific TAM, adoption rate, competition
- Evidence Check: No supporting model found
- Decision: Either build supporting model OR hedge claim
- Recommendation: "New product could capture significant market share if..."
- Rationale: Strategic ambition is good, but needs evidence or acknowledged uncertainty
```

## Accuracy Metrics

**Validation Tracking**:
- Total claims identified: [count]
- Claims verified with evidence: [count]
- Claims flagged as unsupported: [count]
- Inconsistencies resolved: [count]
- Assumptions made explicit: [count]

**Evidence Quality**:
- Claims with strong evidence: [%]
- Claims with weak evidence: [%]
- Claims requiring verification: [%]

## When to Flag vs. Fix

### Automatically Fix:
- Minor inconsistencies (obvious typos in numbers)
- Missing citations you can easily find
- Simple calculation errors
- Clear internal contradictions

### Flag for User Review:
- Competing data sources (which is correct?)
- Strategic claims without supporting models
- Customer claims that seem exaggerated
- Competitive claims that need validation
- Anything where "fixing" requires judgment call

## Expected Output

When applying this Skill, provide:

1. **Validated Document**: Factually accurate version
2. **Verification Summary**: Claims verified vs. flagged
3. **Consistency Report**: Inconsistencies found and resolved
4. **Flag List**: Items requiring user verification
5. **Decision Tree**: Key accuracy choices and rationale

## Integration with Other Skills

- Works AFTER **clarity-editing** (accuracy matters more than brevity)
- Complements data analysis workflows (verify statistical claims)
- Supports customer intelligence work (validate customer language is accurate)
- May conflict with **de-llmification** (precision vs. simplicity tradeoff)

## Accuracy vs. Clarity Tradeoffs

Sometimes accuracy requires complexity:

```
Simplified (Clear but Less Accurate):
"Conversion rate improved 30%"

Accurate (More Words but Precise):
"Conversion rate improved from 2.1% to 2.7% (28% relative increase, 0.6 percentage point absolute increase)"

Decision Framework:
- Executive summary: Use simpler version
- Data section: Use precise version
- Always prefer accuracy when stakes are high
```

---

*This Skill ensures factual correctness and internal consistency. Use it when accuracy matters more than brevity, or when claims need verification before publication.*
