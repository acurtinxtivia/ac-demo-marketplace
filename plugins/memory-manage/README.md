# Memory Manage Plugin

Structured memory system for .claude/memory/ with skills and commands for saving, organizing, and maintaining persistent knowledge across sessions.

## Structure

```
.claude/memory/
├── memory.md           # Index of all files, auto-maintained
├── general.md          # Cross-project facts, preferences, environment
├── domain/
│   ├── {topic}.md     # Domain-specific knowledge (one topic per file)
│   └── example.md
└── tools/
    ├── {tool}.md      # Tool configs, CLI patterns, workarounds
    └── example.md
```

## Skills

### Memory Record
Auto-triggers when you learn something worth remembering, discover a pattern, or make a decision.

- Categorizes to right file (general/domain/tools)
- Writes in simple format: `**[YYYY-MM-DD]** what — why`
- Updates memory.md index immediately
- Confirms what was saved

**Triggers on**: "remember...", "learned that...", "I prefer...", decision discovery, patterns, non-obvious lessons

### Memory Organize
Manual command to audit and consolidate the entire memory system.

- Detects and merges duplicates
- Removes outdated entries
- Fixes miscategorizations
- Splits oversized files
- Rebuilds index
- Shows summary of changes

**Invoke**: `/memory-reorganize` or ask to "reorganize memory"

## Rules

1. **Immediate**: Save facts when learned, not later
2. **Simple entries**: Date, fact, why—nothing more
3. **Read index at session start**: Load memory.md to understand what's available
4. **Auto-index**: Index updates when skills write
5. **Lazy load**: Only read domain/tools files when relevant
6. **Create files as needed**: No pre-planning, just create when first entry lands

## Entry Format

```
**[2026-05-01]** What you learned or decided — Why it matters
```

- Date required, format strict: `[YYYY-MM-DD]`
- What: 1 sentence, what you learned/prefer/decided
- Why: optional but encouraged (helps you decide if still relevant in future)
- No markdown formatting except date brackets

## Example Workflow

**Learn something**: "RTK proxy rewrites commands transparently"

Claude auto-triggers Memory Record skill:
- Routes to tools/cli.md (tool config)
- Adds: `**[2026-05-01]** RTK proxy rewrites git/npm commands — saves 60-90% tokens on dev ops`
- Updates memory.md

**Maintenance**: "Can you reorganize memory?"

You invoke `/memory-reorganize`:
- Skill audits all files
- Consolidates duplicates
- Removes outdated entries (6mo+ old)
- Splits oversized files
- Shows summary of what changed

## Files

- `skills/memory-record/SKILL.md` — Auto-save skill with file routing logic
- `skills/memory-organize/SKILL.md` — Maintenance/audit skill
- `commands/memory-reorganize.md` — Manual trigger for organize skill
- `README.md` — This file

## Tips

- **General.md**: Global preferences, editor setup, workflow habits
- **Domain files**: Non-obvious patterns, design decisions, gotchas in your domains
- **Tools files**: CLI tricks, config snippets, workarounds for tools you use daily
- **Keep entries short**: One-liner facts beat 5-paragraph explanations
- **Reason matters**: "Why" section is what makes old entries still useful or candidates for deletion
