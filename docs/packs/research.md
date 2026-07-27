---
type: pack-readme
title: "Research Pack"
description: "Skills for searching, discovering, and learning from existing knowledge"
date_created: 2026-02-15
tags:
  - research
  - search
  - discovery
  - knowledge
---

# Research Pack

Skills for searching, discovering, and learning from existing knowledge. These skills help you find what you already know before creating new work.

## Skills

### semantic-search
Intelligent knowledge base search prioritizing semantic relevance. Finds conceptually related content even when exact keywords are unknown. Use for knowledge-base-only search; for cross-layer federated search, use `recall` instead.

### recall
Single entry point for "what do we know about X?" Federates across all available knowledge layers (knowledge base, memory, session history, exact match) in parallel and presents unified results with source attribution. Use this when you want comprehensive search across everything.

### best-practices-comparison
Learn from excellent examples to improve document quality. Extracts structural, writing, and communication patterns from high-performing documents and applies them appropriately to current work. Balances imitation with context-appropriate adaptation.

## When to Use This Pack

- **Before creating new documents**: Search first to avoid duplicating existing work
- **During research phases**: Find precedents, patterns, and prior art
- **When improving documents**: Learn from successful examples
- **For knowledge synthesis**: Connect insights across projects and time

## Skill Selection Guide

| Need | Skill |
|------|-------|
| "Find everything about X" across all sources | `recall` |
| Semantic search in knowledge base only | `semantic-search` |
| Learn from successful document examples | `best-practices-comparison` |

## Installation

Copy the `research/` directory into your `.claude/skills/` or add individual skills as needed. These skills are tool-agnostic -- they describe methodology and adapt to whatever search tools are available in your environment.
