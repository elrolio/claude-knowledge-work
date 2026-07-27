---
name: edit-for-linkedin
description: Multi-pass editing suite for LinkedIn thought leadership: stories, career journeys, workplace observations. Runs de-LLMification, clarity, then voice, keeping narrative flow.
---

# Edit for LinkedIn Skill

**Purpose**: Multi-pass editing suite optimized for LinkedIn thought leadership content (stories, journeys, workplace transformation, culture observations)

## When to Use This Skill

- Editing content for LinkedIn publication
- Workplace transformation stories and journey narratives
- Culture observations and professional reflections
- Story-driven thought leadership (not tool reveals)

## Editing Suite Sequence

This skill orchestrates three editing passes in sequence:

### Pass 1: De-LLMification (Critical First)
**Agent**: `de-llmification-editor`
**Why first**: Remove AI patterns while preserving narrative flow. Still bans:
- Corporate speak ("leverage", "facilitate", "synergize")
- Hedging language ("It's important to note that")
- Academic formality ("Furthermore", "Moreover")
- Modern AI tells ("Here's the thing:", "Let that sink in")

But preserves: Slightly more formality acceptable for LinkedIn professional context

### Pass 2: Clarity
**Agent**: `clarity-editor`
**Why second**: Tighten narrative without killing flow:
- Focus on concision within paragraphs
- Allow longer narrative arcs than X/Twitter
- Maintain thought-provoking implications at end

### Pass 3: Voice Validation
**Agent**: `voice-validator` (LinkedIn mode)
**Why third**: Final validation against personal style guide:
- Core signature checks (all 6)
- Pre-flight checklist (all 7 points)
- Anti-slop scan
- Visual rhythm validation (RELAXED - can breathe more)

## LinkedIn-Specific Requirements

### Visual Rhythm (Relaxed Mode)
```
✅ Required:
- Readable paragraph flow (not single sentences)
- Visual breaks between sections
- Not wall-of-text but CAN breathe more than X
- Narrative arcs allowed to develop
- End with thought-provoking implications
```

### Lead Patterns (Observational Authority)
```
✅ Strong LinkedIn openers:
- "I watched..."
- "Yesterday I saw..."
- "Here's what happened..."
- "Something interesting happened at work..."

❌ Avoid on LinkedIn:
- "how to X" (too tactical - save for X)
- Pure tool reveals (LinkedIn wants story)
```

### Structure Template
```
1. Concrete opening - What happened (specific, recent)
2. Process breakdown - How it happened (tools, timeline, steps)
3. Insight delivery - Why it matters (understated but profound)
4. Broader implication - What this means (conversational authority)
```

### Success Metric
**Thought-provoking test**: Does this make someone pause and reconsider something?

## Execution Protocol

When invoked, run the following sequence:

```
Step 1: Run de-llmification-editor on content
        → Output: Human-voiced draft (AI patterns removed, professional tone preserved)

Step 2: Run clarity-editor on de-llmified content
        → Output: Tighter narrative (but not X-style staccato)

Step 3: Run voice-validator (LinkedIn mode) on clarity-edited content
        → Output: Validation report + final fixes

Step 4: Apply priority 1 fixes from validation report
        → Output: Publication-ready LinkedIn content
```

## Output Format

```markdown
## LinkedIn Edit Complete

### Pass Results

| Pass | Agent | Key Changes |
|------|-------|-------------|
| 1. De-LLMification | de-llmification-editor | [summary of AI patterns removed] |
| 2. Clarity | clarity-editor | [word count reduction, narrative tightening] |
| 3. Voice Validation | voice-validator | [signature status, pre-flight results] |

### Final Content

[Publication-ready LinkedIn content with narrative flow formatting]

### Validation Summary

**Core Signatures**: [X/6 passing]
**Pre-Flight**: [X/7 passing]
**Anti-Slop**: [clean/issues found]
**Observational Authority**: [strong/needs strengthening]
**Thought-Provoking End**: [yes/needs work]

### Remaining Considerations

[Any optional improvements or alternative angles]
```

## Key Differences from X/Twitter Suite

| Aspect | X/Twitter | LinkedIn |
|--------|-----------|----------|
| Visual rhythm | Strict (one sentence/line) | Relaxed (can breathe) |
| Hook style | Tactical ("how to") | Story ("I watched...") |
| Length | Shorter, scannable | Longer narrative OK |
| Ending | Punchy understatement | Thought-provoking implication |
| Formality | Casual mentor | Professional observer |

## Integration Notes

- This skill is the LinkedIn variant of the thought leadership editing suite
- Uses relaxed visual rhythm rules (narrative flow)
- Prioritizes observational authority and story arc
- Related skills: `/edit-for-x` (tactical mode), `/edit-for-blog` (long-form mode)

---

*LinkedIn editing suite for thought leadership. Chains de-llmification → clarity → voice validation with relaxed visual rhythm for story-driven content.*
