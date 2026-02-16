#!/bin/bash
# Hook: compound-phase-enforcer
# Triggers after significant work sessions to remind about compound learning phase.
# Install: Add to .claude/settings.json hooks section with event "stop" or "notification".
#
# This hook checks if the session produced substantial output (new files, significant edits)
# and reminds the user to run compound learning extraction if they haven't already.

VAULT_ROOT="${CLAUDE_VAULT_ROOT:-.}"
INSIGHTS_DIR="$VAULT_ROOT/insights"
SESSIONS_DIR="$VAULT_ROOT/sessions"
WORKING_DIR="$VAULT_ROOT/working"

# Count files modified in the last 30 minutes
RECENT_CHANGES=$(find "$WORKING_DIR" -name "*.md" -mmin -30 2>/dev/null | wc -l | tr -d ' ')
RECENT_SESSIONS=$(find "$SESSIONS_DIR" -name "*.md" -mmin -30 2>/dev/null | wc -l | tr -d ' ')

if [ "$RECENT_CHANGES" -ge 2 ] && [ "$RECENT_SESSIONS" -eq 0 ]; then
  echo "COMPOUND PHASE REMINDER: You produced ${RECENT_CHANGES} working documents this session."
  echo "Consider running /capture to extract learnings before closing."
  echo ""
  echo "Compound extraction captures:"
  echo "  - Patterns (reusable approaches)"
  echo "  - Preferences (style/format choices)"
  echo "  - Failures (what went wrong, how to prevent)"
  echo "  - Templates (reusable structures)"
fi
