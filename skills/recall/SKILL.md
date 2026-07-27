---
name: recall
description: Single entry point for "what do we know about X?" -- searches all available knowledge layers in parallel, deduplicates, and presents unified results with source attribution.
keywords: recall, search, federated, memory, knowledge, find, everything
---

## Purpose

Single entry point for "what do we know about X?" Searches all available knowledge layers in parallel, deduplicates, and presents unified results with source attribution.

## When to Use

- "What do we know about [topic]?"
- "Find everything about [topic]"
- "Recall [topic]"
- "What have we discussed about [topic]?"
- "Search all memory for [topic]"
- Before creating new documents (check if content already exists)
- When a single-source search returned thin results

## Architecture

This skill federates across **all available retrieval layers** and uses the LLM as a natural language reranker:

| Layer | Purpose | Speed |
|-------|---------|-------|
| Knowledge base search | Deep document content, archived observations | ~2-5s |
| Memory/observation store | Recent strategic decisions, session summaries, discoveries | ~1-2s |
| Session history | Past session records, what was discussed when | ~1-2s |
| Exact match (grep) | Precise keyword hits in key directories | <1s |

**Adapt layers to your environment.** Not every layer will be available in every setup. Use what you have -- the key principle is *federated search across all sources*.

## Execution Protocol

### Step 1: Parse the Query

Extract the core concept from the user's request. Identify:
- **Primary topic**: The main subject to search
- **Time scope**: Recent (weeks), historical (months), or all-time
- **Specificity**: Broad exploration vs. specific fact-finding

### Step 2: Parallel Search (All Available Layers)

Fire all available searches simultaneously. Never skip a layer that's available.

**Knowledge base** (semantic or hybrid search):
- Natural language query matching user's topic
- Limit to ~10 results, filter by relevance threshold

**Memory/observation store** (if available):
- Search for topic-related observations and decisions

**Session history** (if available):
- Search past session records for discussions on this topic

**Exact match** (grep):
- Key terms from topic
- Search across knowledge base files
- Limit to ~10 file matches

### Step 3: Synthesize Results

Present results in this format:

```markdown
## Recall: [Topic]

### Knowledge Base Documents
- **[filename]** (score: X.XX) -- [one-line summary of relevance]
- **[filename]** (score: X.XX) -- [one-line summary]
[up to 5 most relevant]

### Memory Observations
- **[ID/date]** -- [title/summary]
[up to 5 most relevant]

### Session History
- **Session [date]** -- [what was discussed]
[up to 3 most relevant]

### Exact Matches
- [file paths with exact keyword hits]

### Cross-Source Connections
[Note any topic that appears across multiple sources -- these are high-confidence results]

### Gaps
[Note what's NOT in any source -- potential knowledge gaps worth filling]
```

### Step 4: Offer Follow-Up

After presenting results, offer:
- "Want me to read any of these in full?"
- "Should I search deeper on any sub-topic?"
- "Want me to create a synthesis document from these sources?"

## Key Principles

1. **Always search all available layers.** The whole point is federation. Single-source search is what we're replacing.
2. **Cross-source hits are gold.** If the same concept appears in multiple sources, it's highly relevant. Call this out explicitly.
3. **Recency matters.** Recent observations (weeks) are often more relevant than old documents. Weight accordingly in synthesis.
4. **Don't over-retrieve.** Top 5 per source is usually enough. The user can ask for more.
5. **Acknowledge gaps.** If a topic has NO hits in any source, say so -- that's useful information too.

## When to Suggest This Skill Proactively

- User asks a question that might have been discussed in a previous session
- User is about to create a new document on a topic that likely has prior art
- User says "I think we talked about this before"
- Research task that should build on existing knowledge

---

*This skill replaces manual "check here, then check there" workflows with a single comprehensive search.*
