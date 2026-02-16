---
title: market-health-check
description: Streamline TAM/market analysis to health check format (numbers-first, no fluff)
---

# Market Health Check Skill

Transform market analysis documents into streamlined health check format following validated patterns from December 2025 TAM analysis project.

## What This Does

Applies these optimizations:
1. **Verify Year 1 revenue in TL;DR** (add if missing)
2. **Add growth comparison** (market CAGR vs our growth = multiple)
3. **Remove execution plans** (milestones, timelines, validation gates)
4. **Check word count** (flag if >700 for one-pager, target 500-700)
5. **Ensure sources inline** (move from footnotes to inline citations)
6. **Strip strategic theater** ("compelling", "strategic opportunity", "significant")
7. **Split dense paragraphs** (>4 sentences)
8. **Make calculations visible** (show math, not just results)

## Usage

```bash
/market-health-check
```

Applies to current document in conversation. Or specify file:

```bash
/market-health-check working/analysis/market-sizing.md
```

## Required Elements

1. **Year 1 revenue explicit** in TL;DR (not buried in tables)
   - Format: "**Year 1 (2026): $XM revenue** (A users x $B ARPU)"
   - Calculation shown (transparency for Finance)

2. **Growth comparison**: "Market X% CAGR, we're Y% = Z.Wx faster/slower"
   - Shows health check: outpacing market = PMF validation
   - Multiple calculated explicitly (not just "faster")

3. **Sources inline**: Citations immediately after claims (not footnotes)
   - Format: "Market is $XB ([Source](URL)), growing at Y%"

4. **Penetration % shown**: "We have X% of Y addressable market"
   - Current position explicit, addressable market sized

5. **Calculations visible**: "A users x $B ARPU = $C revenue"
   - Show your work (Finance requirement)

6. **One-pager length**: 500-700 words maximum

## What NOT to Include

Analysis documents must contain only facts. Keep these out:
- Execution plans (milestones, timelines, validation gates with dates)
- Strategic recommendations ("We should...", "Consider...", "Opportunity to...")
- Positioning frameworks (save for separate strategy documents)
- Strategic theater ("compelling", "strategic opportunity", "significant")
- Dense paragraphs (>4 sentences — split them)
- Hidden calculations (show math, don't just state results)

## TL;DR Template (3 Paragraphs)

**Paragraph 1**: Market size + source + growth
> "The [vertical] market is $XB ([Source](URL)), [key characteristic]. [Segment] = $YM TAM, growing at Z% CAGR."

**Paragraph 2**: Current position + data
> "[Company] serves X users (Y% of [total market] users, [chart](URL)). This is Z% of A addressable. Market growing at B% CAGR, we're growing at C% = D.Ex faster."

**Paragraph 3**: Year 1 target + validation
> "**2025 TAM**: $XM
> **2030 TAM**: $YM
> **Year 1 (2026)**: $ZM revenue (A users x $B ARPU)
>
> **Validation**: [One sentence with sources]"

## Validation Approach

Tactical number checks (not comprehensive re-research):
- Specific claims: "Is X% accurate?" (not "What does market research say?")
- Directional cross-references (increases/decreases/maintains confidence)
- Single-sentence findings with sources
- Accept uncertainty where data unavailable

Do NOT redo entire analyses, require perfect validation of every assumption, or create comprehensive market research when validating specific numbers.

## Output

Streamlined version following pattern:

**TL;DR Structure** (3 paragraphs):
1. Market size + source + growth rate
2. Current position + chart + penetration %
3. Year 1 revenue + TAM + validation quote

**Body optimizations**:
- Numbers-first presentation
- Sources visible inline with data
- Tables: 3-4 columns max, bold key years
- Growth comparison table explicit
- No execution plans or strategic recommendations

**Typical result**: 60-70% word count reduction

## When to Use

**Use for**: TAM analyses, market sizing, penetration/market share assessments, competitive position analyses, product usage health checks, growth rate comparisons

**Don't use for**: Strategy recommendations, GTM execution plans, positioning frameworks, product requirements, campaign briefs

## Example Transformation

**Before** (1,850 words, dense):
> "The video podcasting market is transforming from a 17% baseline..."

**After** (580 words, streamlined):
> "The podcast industry is $39.6B, growing at 29% CAGR (Mordor Intelligence). Video podcasts = 17% of 4.52M total..."

**What changed**: Market context first, sources inline, specific numbers, no strategic framing, calculation visible.

## Pattern Applied

**Numbers-first**: Lead with market size -> show current position -> compare growth rates -> state TAM explicitly

**Source visibility**: Inline citations ([Source](URL)) immediately after claims

**Brevity discipline**: Can you say it in half the words? If not, you don't understand it yet. Target 60-70% word count reduction from draft.

## Related

- `finance-ready` skill — Broader Finance optimization (includes strategic context)
- `finance-editor` agent — Applies these patterns automatically

---

**Validated by**: Real-world TAM analysis projects (67-82% word count reduction achieved)
**Pattern source**: User feedback on streamlined format (numbers-first, sources visible, no fluff)
