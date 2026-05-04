#!/bin/bash
# Gather current session summary: todos, decisions, blockers, git state
# Output: markdown text suitable for pasting into new session

set -e

# Colors for output (disabled in non-interactive)
if [[ -t 1 ]]; then
  BOLD='\033[1m'
  NC='\033[0m'
else
  BOLD=''
  NC=''
fi

echo "${BOLD}## Session Context${NC}"
echo ""
echo "**Date**: $(date '+%Y-%m-%d %H:%M')"
echo "**Branch**: $(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'unknown')"
echo ""

# === ACTIVE TODOS ===
echo "${BOLD}### Active Todos${NC}"
TODO_FOUND=0

# Check .claude/plans or memory for todos
if [[ -f ".claude/plans/current.md" ]]; then
  echo "From .claude/plans/current.md:"
  echo '```'
  grep -E "^\s*- \[( |x)\]" ".claude/plans/current.md" 2>/dev/null || echo "(none active)"
  echo '```'
  TODO_FOUND=1
fi

if [[ ! $TODO_FOUND -eq 1 ]]; then
  # Look for CLAUDE.md or MEMORY.md
  if [[ -f "CLAUDE.md" ]]; then
    grep -A 20 "## TODO\|## Tasks" CLAUDE.md 2>/dev/null | head -15 && TODO_FOUND=1
  fi
fi

if [[ ! $TODO_FOUND -eq 1 ]]; then
  echo "(none found - check .claude/plans or CLAUDE.md)"
fi
echo ""

# === CURRENT PLAN ===
echo "${BOLD}### Current Plan${NC}"
PLAN_FOUND=0

if [[ -d ".claude/plans" ]]; then
  for plan_file in .claude/plans/*.md; do
    if [[ -f "$plan_file" ]]; then
      echo "From $(basename "$plan_file"):"
      head -30 "$plan_file"
      PLAN_FOUND=1
      break
    fi
  done
fi

if [[ ! $PLAN_FOUND -eq 1 ]]; then
  echo "(none found)"
fi
echo ""

# === KEY DECISIONS & BLOCKERS ===
echo "${BOLD}### Key Decisions & Blockers This Session${NC}"

# Check memory directory for recent decision/feedback files
if [[ -d ".claude/projects" ]]; then
  MEM_PATH=$(find .claude/projects -type d -name "memory" 2>/dev/null | head -1)
  if [[ -n "$MEM_PATH" ]]; then
    # List recent memory files (modified in last 2 hours)
    find "$MEM_PATH" -name "*.md" -type f -mmin -120 2>/dev/null | while read -r mfile; do
      echo "From $(basename "$mfile"):"
      head -10 "$mfile"
      echo ""
    done
  fi
fi

echo "(check CLAUDE.md or memory files for detailed decisions)"
echo ""

# === FILES CHANGED ===
echo "${BOLD}### Files Changed${NC}"
git status --short 2>/dev/null || echo "(not a git repo)"
echo ""

# === RECENT COMMITS ===
echo "${BOLD}### Recent Commits${NC}"
git log --oneline -5 2>/dev/null || echo "(no commits)"
echo ""

echo "---"
echo ""
echo "### How to Resume"
echo ""
echo "Paste this summary into the new session's opening prompt. Files modified above can be reviewed with \`git diff\`. Continue from the **Current Plan** or latest blocker."
