# Claude Knowledge Work — Plugin Instructions

This plugin configures Claude Code for structured knowledge work: research, strategy, writing, and analysis. It adds skills, agents, and a compound learning system that improves with use.

## Four-Phase Workflow

All significant work follows four sequential phases. Complete one before starting the next.

### 1. Research
Gather context before producing anything. Search existing documents, check precedents, map stakeholders, identify constraints.
- Output: structured plan or context summary
- Gate: constraints documented, precedents reviewed, plan clear

### 2. Work
Execute against the plan using domain-specific skills. Don't re-research mid-draft.
- Output: deliverable draft
- Gate: deliverable complete, ready for review

### 3. Review
Validate before shipping. Rigor determined by Stakes Classification (below).
- Output: reviewed deliverable
- Gate: review checklist complete — clarity, evidence, alternatives, risks addressed

### 4. Compound
Extract learnings after significant work. What patterns emerged? What would we do differently?
- Output: insight files, skill updates, memory entries
- Gate: learnings captured, skill files updated if warranted

**Phase shortcuts by complexity:**
- Trivial (quick answer, short reply): Work only
- Standard (brief, analysis, positioning): Research → Work → Review
- High-stakes (exec deliverable, customer-facing, finance-reviewed): All four phases

## Stakes Classification

Determine review rigor upfront. When unclear, ask the user.

**Low Stakes** — Internal updates, meeting notes, working drafts, routine status
- Review: Quick sweep (5 checks, 2-3 min). No compound phase.

**Medium Stakes** — Campaign briefs, positioning drafts, competitive analyses, one-pagers for peer review
- Review: Business sweeps (clarity sweeps 1-5). Compound phase optional.
- Use `/clarity` in business mode, accuracy check on key claims.

**High Stakes** — Exec one-pagers, finance-reviewed docs, customer-facing positioning, major strategic recommendations
- Review: Full battery — `/clarity` (all 7 sweeps) + `/strategic-interview` (validation) + accuracy validation + sensitivity scan
- Compound phase: mandatory. Extract patterns, update skills, capture insights.

**Auto-detect signals**: Finance audience → High. Executive stakeholders → High. Customer-facing → High. Internal working doc → Low. Cross-functional → Medium+.

## Compound Phase Protocol

After completing significant work, extract four types of learnings:

### 1. Patterns
What approach worked? What would you reuse? Append to relevant skill file or create an atomic insight file in `insights/[skill-name]/`.

### 2. Templates
Did the work produce a reusable structure? Save as a template with parameterized placeholders in `templates/`.

### 3. Preferences
What style, tone, or format choices did the user reinforce or correct? Update skill guidance sections.

### 4. Failures
What went wrong? Why? How to prevent it next time? These are the most valuable compound learnings — document anti-patterns explicitly.

### Insight File Format

Every insight is one file, stored in `insights/[skill-name]/`. Use this YAML frontmatter:

```yaml
---
type: pattern | template | preference | failure
skill: [skill-name]
category: [subcategory]
date: YYYY-MM-DD
project: [project-name]
takeaway: "One sentence — the searchable summary"
tags: [tag1, tag2]
---
```

Body has two sections: **Evidence** (what happened, what data supports this) and **Application** (when and how to apply this learning).

### Precedent Search

Before starting significant work with any skill, search for existing insights in `insights/[skill-name]/`. Don't re-discover what was already learned.

## Session Closing Protocol

When the user ends a session (says "let's wrap up," "I'm done," or runs a capture command):

1. **Session capture** — Summarize what was done, what remains, follow-up items.
2. **Auto-diary extraction** — Extract decision-log entry from the conversation. Write to `sessions/decision-logs/YYYY-MM-DD-[topic].md`. Extract directly from context — no user questions. Target 3-5 of these memory types:
   - Decision (choices between alternatives, with rationale)
   - Insight (cross-session discoveries)
   - Confidence (certainty levels with evidence)
   - Pattern Seed ("this is the Nth time we've seen...")
   - Commitment (promises or follow-ups needed)
   - Learning (technical or strategic discoveries)
   - Correction (course corrections made)
   - Cross-Initiative (findings that apply elsewhere)
   - Workflow Note (process observations)
   - Gap (missing information identified)
3. **Compound extraction** — For Medium+ stakes sessions, extract insights to `insights/` directory.
4. **Periodic reflect** — Suggest running `/reflect` weekly or monthly to synthesize accumulated diary entries and insights into cross-session patterns.

## Skill Feedback Loop

Skills are self-improving. After running a skill on real work:
- If the skill produced unexpected results or the user corrected the output, update the skill's guidance.
- Skills with "Observed Patterns" or "Lessons Learned" sections accumulate institutional knowledge.
- After using the same skill 3+ times on similar work, trigger explicit pattern extraction.

## Available Skills

### Core Skills (always active)
- `/diary` — Decision-log extraction with 10 memory types
- `/reflect` — Cross-session pattern analysis
- `/strategic-interview` — Socratic problem modeling and validation

### Editing Pack (`packs/editing/`)
- `/clarity` — 7-sweep structural and rhetorical editing
- `/de-llm` — Strip AI-generated patterns from writing
- `/accuracy` — Evidence and claim validation
- `/edit-for-blog` — Blog post optimization
- `/edit-for-linkedin` — LinkedIn post formatting
- `/edit-for-x` — X/Twitter thread formatting

### Strategy Pack (`packs/strategy/`)
14 skills covering market analysis, growth strategy, pricing, launch planning, content strategy, and more. Each skill encodes a specific expert methodology.

### Research Pack (`packs/research/`)
- `/recall` — Federated search across vault, memory, and tools
- `/semantic-search` — Semantic document search
- `/best-practices` — Comparative analysis of industry approaches

### Workflow Skills
- `workflow-compound` — Automated compound phase execution
- `workflow-review` — Stakes-based review orchestration

## Review Agents

Agents in `agents/review/` run as background validators:
- `accuracy-editor` — Fact and claim verification
- `blind-spot-detector` — Identifies missing perspectives and assumptions
- `best-practices-editor` — Checks against industry standards

## Compound Agents

Agents in `agents/compound/` handle automated learning extraction:
- `diary-extractor` — Background diary entry generation
- `insight-writer` — Atomic insight file creation
- `pattern-synthesizer` — Cross-insight pattern detection
- `skill-updater` — Applies learnings back to skill files
