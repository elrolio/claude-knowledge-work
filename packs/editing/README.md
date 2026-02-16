# Editing Pack

Editorial pipeline for thought leadership publishing. Six skills that chain together to transform AI-assisted drafts into publication-ready content with human voice, structural clarity, and factual accuracy.

## Skills

| Skill | Description |
|-------|-------------|
| **clarity-editing** | Strunk & White principles + Seven Sweeps framework for concision and scannability |
| **de-llmification** | Remove AI writing patterns and restore natural human voice |
| **edit-for-x** | Multi-pass editing suite for X/Twitter short-form thought leadership |
| **edit-for-linkedin** | Multi-pass editing suite for LinkedIn story-driven thought leadership |
| **edit-for-blog** | Multi-pass editing suite for blog posts and newsletters (most comprehensive) |
| **accuracy-validation** | Claim verification, data consistency, and source attribution checking |

## Install

```bash
cp -r packs/editing/* ~/.claude/skills/
```

Or copy individual skills:

```bash
cp -r packs/editing/clarity-editing ~/.claude/skills/
cp -r packs/editing/de-llmification ~/.claude/skills/
```

## How Skills Chain Together

The editing pack is designed as a pipeline. Each skill handles one dimension of quality:

```
Draft Content
    │
    ▼
┌─────────────────┐
│ clarity-editing  │  Structure, concision, scannability
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ de-llmification  │  Human voice, remove AI patterns
└────────┬────────┘
         │
         ▼
┌─────────────────────┐
│ accuracy-validation  │  Verify claims, check consistency (optional)
└────────┬────────────┘
         │
         ▼
   Publication-Ready
```

### Platform-Specific Suites

The three `edit-for-*` skills orchestrate this pipeline automatically with platform-tuned settings:

| Suite | Pipeline Order | Visual Rhythm | Best For |
|-------|---------------|---------------|----------|
| **edit-for-x** | de-llm → clarity → voice | Strict (one sentence/line) | Tool reveals, gists, tips |
| **edit-for-linkedin** | de-llm → clarity → voice | Relaxed (narrative flow) | Stories, culture observations |
| **edit-for-blog** | clarity → de-llm → accuracy → voice | Structured (headers + bullets) | Long-form guides, newsletters |

### Standalone Use

Each skill also works independently:

- **clarity-editing** alone for internal docs, Notion pages, strategy documents
- **de-llmification** alone for quick AI pattern removal on any content
- **accuracy-validation** alone for fact-checking data-heavy documents

## Voice Validation

The platform suites reference a `voice-validator` agent in their final pass. This is a placeholder for your own voice/style validation agent. Create one that checks your personal writing style, or remove that pass from the pipeline if not needed.

## Self-Improving

Both `clarity-editing` and `de-llmification` include "Observed Patterns" sections designed to grow over time. After each editing pass, append new patterns you discover. The skills get sharper with every use.
