---
name: edit-for-blog
description: Multi-pass editing suite for long-form thought leadership: blog posts, newsletters, and guides. Runs clarity, de-LLMification, accuracy, and voice passes in that order.
---

# Edit for Blog/Newsletter Skill

**Purpose**: Multi-pass editing suite optimized for long-form thought leadership content (blog posts, newsletters, comprehensive guides)

## When to Use This Skill

- Editing blog posts for publication
- Newsletter content preparation
- Long-form guides and comprehensive write-ups
- Any substantial thought leadership piece (500+ words)

## Editing Suite Sequence

This skill orchestrates four editing passes in sequence (most comprehensive suite):

### Pass 1: Clarity (Structure First)
**Agent**: `clarity-editor`
**Why first**: Establish scannable structure before voice refinement:
- 25-35% word reduction target
- Create scannable headers and bullets
- Break long paragraphs
- Establish logical flow

### Pass 2: De-LLMification (Voice Second)
**Agent**: `de-llmification-editor`
**Why second**: Remove AI patterns from tightened content:
- AI tells accumulate in longer pieces - critical to catch all
- Corporate speak removal
- Hedging elimination
- Modern AI pattern detection (especially important in long-form)

### Pass 3: Accuracy (Claims Third - Conditional)
**Agent**: `accuracy-editor`
**When**: Only if content makes factual claims, data assertions, or tool comparisons
**Skip if**: Pure opinion, reflection, or story-driven piece
**Why third**: Verify claims in clean, human-voiced content:
- Data claim verification
- Tool comparison accuracy
- Methodology assertions
- Internal consistency check

### Pass 4: Voice Validation (Final)
**Agent**: `voice-validator` (Blog mode)
**Why fourth**: Final validation against full style guide:
- All 6 core signature checks
- Complete 7-point pre-flight checklist
- Full anti-slop scan (critical for long-form)
- Cluster alignment assessment

## Blog-Specific Requirements

### Structure Standards
```
✅ Required:
- Clear headers for scannable navigation
- Short paragraphs (3-4 sentences max)
- Bullet/numbered lists where appropriate
- Visual breaks between major sections
- Action-oriented conclusion
```

### Voice Cluster Guidance

For blog posts, blend clusters intentionally:

```
Opening Hook:
- Enthusiastic Builder vulnerability ("This actually worked first try, which never happens")
- OR Observational authority ("Watched something interesting...")

Body Content:
- Technical Observer (balanced skepticism, nuanced takes)
- Behind-the-Scenes (actual configs, systems revealed)

Closing:
- Framework Teacher (numbered takeaways, repeatable systems)
- OR Confident understatement (let story carry weight)
```

### Anti-Slop (Extra Critical)

Long-form content is where AI tells accumulate most. Extra vigilance for:
```
❌ Watch especially for:
- Rhythm monotony (every paragraph ending same way)
- Repeated structures across sections
- "Here's the thing:" creeping in at section starts
- Binary contrasts appearing in multiple sections
- Em-dash overuse throughout
```

### Success Metrics
1. **Bookmark test**: Would I bookmark this?
2. **Skim test**: Can someone get value from headers + bold text only?
3. **Action test**: Can reader do something specific after reading?

## Execution Protocol

When invoked, run the following sequence:

```
Step 1: Run clarity-editor on content
        → Output: Structured, scannable draft (25-35% reduction)

Step 2: Run de-llmification-editor on structured content
        → Output: Human-voiced draft (AI patterns removed)

Step 3: [CONDITIONAL] If claims present, run accuracy-editor
        → Output: Verified draft (claims checked)
        → Skip if: Pure opinion/reflection piece

Step 4: Run voice-validator (Blog mode) on verified content
        → Output: Validation report + final fixes

Step 5: Apply priority 1 fixes from validation report
        → Output: Publication-ready blog/newsletter content
```

## Output Format

```markdown
## Blog/Newsletter Edit Complete

### Pass Results

| Pass | Agent | Key Changes |
|------|-------|-------------|
| 1. Clarity | clarity-editor | [word count: before → after, structure changes] |
| 2. De-LLMification | de-llmification-editor | [AI patterns removed count] |
| 3. Accuracy | accuracy-editor | [claims verified/flagged] OR [skipped - no claims] |
| 4. Voice Validation | voice-validator | [signature status, pre-flight results] |

### Metrics

- **Word count reduction**: [X]% ([before] → [after])
- **AI patterns removed**: [count]
- **Claims verified**: [count] OR N/A
- **Pre-flight passing**: [X/7]

### Final Content

[Publication-ready blog content with proper header structure]

### Validation Summary

**Core Signatures**: [X/6 passing]
**Pre-Flight**: [X/7 passing]
**Anti-Slop**: [clean/issues found]
**Cluster Alignment**: [assessment]

### Remaining Considerations

[Any optional improvements, alternative angles, or follow-up content ideas]
```

## Key Differences from Other Suites

| Aspect | X/Twitter | LinkedIn | Blog |
|--------|-----------|----------|------|
| Passes | 3 | 3 | 4 |
| Word reduction | Aggressive | Moderate | 25-35% target |
| Accuracy check | No | No | Yes (if claims) |
| Anti-slop | Standard | Standard | Extra vigilant |
| Cluster blend | Single | Single | Intentional mix |
| Length | Short | Medium | Long |

## Accuracy Pass Decision Tree

```
Does content contain:
├── Data claims ("X% improvement", "Y users") → RUN accuracy-editor
├── Tool comparisons ("X is better than Y because") → RUN accuracy-editor
├── Methodology assertions ("This works because") → RUN accuracy-editor
├── Statistics or numbers → RUN accuracy-editor
└── Pure opinion/reflection/story → SKIP accuracy-editor
```

## Integration Notes

- This skill is the most comprehensive editing suite (4 passes)
- Order differs from X/LinkedIn (clarity first, not de-llmification)
- Includes conditional accuracy pass for claim-heavy content
- Extra anti-slop vigilance for long-form content
- Related skills: `/edit-for-x` (short tactical), `/edit-for-linkedin` (medium story)

---

*Blog/newsletter editing suite for thought leadership. Chains clarity → de-llmification → accuracy (conditional) → voice validation for publication-ready long-form content.*
