---
name: semantic-search
description: Intelligent knowledge base search prioritizing semantic relevance with transparent tool selection. Finds conceptually related content even when exact keywords are unknown.
keywords: search, semantic, discovery, patterns, knowledge, find
---

## Purpose

Intelligent search that prioritizes semantic relevance over exact keyword matching. As your knowledge base grows, semantic search becomes increasingly valuable for connecting ideas across time and domains.

**Note**: For comprehensive cross-layer search (knowledge base + memory + sessions), use `/recall` instead. This skill is for knowledge-base-only semantic search.

## When to Use

- Finding conceptually related content across a growing knowledge base
- Discovering patterns and precedents in strategic work
- Researching previous approaches to similar challenges
- Connecting insights across projects and intelligence domains
- Exploring content when exact keywords are unknown
- Quick scoped search when you know the directory

## Search Tool Priority Chain

### 1. Semantic/Hybrid Search (PRIMARY -- broad search)

**Advantages**: Combines keyword and semantic matching. Best retrieval quality. Catches both exact and conceptual matches.

**When to use**: "Find everything about X", broad exploration, before creating new documents (check for existing content), cross-referencing topics.

Use whatever semantic search tool is available in your environment (vector search, hybrid search, embedding-based search). Configure with:
- Natural language query describing what you're looking for
- Reasonable result limit (10 is a good default)
- Minimum relevance threshold to filter noise

### 2. Scoped Semantic Search (SECONDARY -- directory-focused)

**Advantages**: Fast for scoped searches in known directories, distance-based scoring, good for iterative narrowing.

**When to use**: You know which directory to search. Quick focused lookup. Pipeline workflows.

**Parameter Guidelines**:
- Context lines: ~40 lines provides adequate context
- Distance threshold: 0.35 is a balanced relevance cutoff (0.0 = identical, 1.0 = very different)
- Top-K: Use when you want exactly N results instead of distance filtering

### 3. Grep/Exact Search (FALLBACK -- exact match)

**When to use**: Need exact pattern matching, regex capabilities, or known keyword.

Use your environment's grep tool with appropriate parameters for exact matching.

## Execution Protocol

### Step 1: Choose Search Strategy

| Scenario | Tool | Reason |
|----------|------|--------|
| Broad "find everything about X" | Semantic/hybrid search | Best retrieval quality |
| Known directory, quick lookup | Scoped search | Faster, focused |
| Exact keyword needed | Grep | Precise match |
| Cross-layer search (KB + memory) | `/recall` skill | Full federation |

### Step 2: Execute Search

Report which tool was used and result quality:
- `Search (hybrid) - [N] results above relevance threshold`
- `Search (scoped) - [N] results within distance threshold`
- `Search (exact) - [N] files matched`

### Step 3: Interpret Results

**High Quality Match**:
- Low distance score / high relevance score
- Query terms appear in context
- Content directly addresses query concept
- Relevant file path/location

**Low Quality Match**:
- High distance score / low relevance
- Query terms absent from context
- Tangential content connection
- Unexpected file location

## Advanced Usage Patterns

### Progressive Refinement

**Start Broad**: Wide distance threshold, more results
**Narrow Down**: Tighter threshold, more specific query
**Pinpoint**: Very tight threshold, highly specific query

### Hybrid Strategies

**Exact -> Semantic**: Start with known keyword, expand to related concepts.
**Semantic -> Exact**: Start with concept discovery, filter to specific mentions.

## Always Report Tool Used

Every search response must clearly state which tool was used and result quality. Never present results without attribution.

## Core Principle

Semantic search discovers insights through conceptual understanding, not just keyword matching. As your knowledge base grows, semantic capabilities become increasingly valuable for connecting ideas across time and domains.
