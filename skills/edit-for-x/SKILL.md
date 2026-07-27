---
name: edit-for-x
description: Multi-pass editing suite for X/Twitter short-form: tool reveals, gists, workflow tips. Runs de-LLMification, clarity, then voice, enforcing one sentence per line.
---

# Edit for X/Twitter Skill

**Purpose**: Multi-pass editing suite optimized for X/Twitter thought leadership content (tools, systems, gists, actionable workflows)

## When to Use This Skill

- Editing content for X/Twitter publication
- Preparing gists, screenshots, workflow reveals
- Tool discovery posts, system shares, actionable tips
- Any short-form thought leadership for X platform

## Editing Suite Sequence

This skill orchestrates three editing passes in sequence:

### Pass 1: De-LLMification (Critical First)
**Agent**: `de-llmification-editor`
**Why first**: Remove AI patterns before structure optimization. Your style guide explicitly bans:
- "Here's the thing:" openers
- Binary contrasts ("Not X but Y") overuse
- Dramatic fragmentation
- Em-dash reveals
- Metronomic sentence endings

### Pass 2: Clarity
**Agent**: `clarity-editor`
**Why second**: Apply Strunk & White principles to human-voiced content:
- Word-level simplicity ("use" not "utilize")
- Sentence concision
- Scannable structure

### Pass 3: Voice Validation
**Agent**: `voice-validator` (X/Twitter mode)
**Why third**: Final validation against personal style guide:
- Core signature checks (all 6)
- Pre-flight checklist (all 7 points)
- Anti-slop scan
- Visual rhythm validation (one sentence per line - STRICT for X)

## X/Twitter-Specific Requirements

### Visual Rhythm (Strict Mode)
```
✅ Required:
- One sentence per line
- White space matters - give eyes a place to rest
- No walls of text - break dense paragraphs
- Use "-" or ">" or "1." for lists
- Short punchy hooks that signal value immediately
- Structure should look easy to read BEFORE someone starts reading
```

### Hook Patterns That Work
```
- "how to X"
- "why X doesn't work"
- "the X mistake you're making"
- Observational: "Watched something interesting yesterday..."
- Timeline: "Our QA engineer just shipped a fix in 10 minutes..."
- Tool Stack: "Cursor + ChatGPT + determined engineer = ..."
- Avant Normal: "Sometimes the experimental just becomes normal..."
```

### Success Metric
**Bookmark test**: Would I bookmark this if someone else wrote it?

## Execution Protocol

When invoked, run the following sequence:

```
Step 1: Run de-llmification-editor on content
        → Output: Human-voiced draft (AI patterns removed)

Step 2: Run clarity-editor on de-llmified content
        → Output: Concise, simple, scannable draft

Step 3: Run voice-validator (X mode) on clarity-edited content
        → Output: Validation report + final fixes

Step 4: Apply priority 1 fixes from validation report
        → Output: Publication-ready X/Twitter content
```

## Output Format

```markdown
## X/Twitter Edit Complete

### Pass Results

| Pass | Agent | Key Changes |
|------|-------|-------------|
| 1. De-LLMification | de-llmification-editor | [summary of AI patterns removed] |
| 2. Clarity | clarity-editor | [word count reduction, simplifications] |
| 3. Voice Validation | voice-validator | [signature status, pre-flight results] |

### Final Content

[Publication-ready X/Twitter content with one sentence per line formatting]

### Validation Summary

**Core Signatures**: [X/6 passing]
**Pre-Flight**: [X/7 passing]
**Anti-Slop**: [clean/issues found]
**Bookmark Test**: [likely yes/needs work]

### Remaining Considerations

[Any optional improvements or alternative angles]
```

## Integration Notes

- This skill is the X/Twitter variant of the thought leadership editing suite
- Uses strict visual rhythm rules (one sentence per line)
- Prioritizes hook quality and bookmarkability
- Related skills: `/edit-for-linkedin` (story mode), `/edit-for-blog` (long-form mode)

---

*X/Twitter editing suite for thought leadership. Chains de-llmification → clarity → voice validation with strict visual rhythm rules.*
