# Session Summarize Plugin

Quickly summarize current Claude Code session to resume work in fresh sessions.

## Usage

Type `/session-summarize` to generate a markdown block containing:
- Active todos and current plan
- Key decisions made this session
- Blockers or open questions
- List of changed files
- Recent commits

Output is formatted for pasting into a new session's opening prompt.

## What Gets Captured

The summarizer checks these sources in order:

1. **Plans**: Active plan files in `.claude/plans/`
2. **Todos**: From CLAUDE.md or memory files
3. **Memory**: Recent decision/feedback/project files (last 2 hours)
4. **Git**: File changes and commit history this session
5. **Conversation**: Decisions and blockers from this session's chat

## Example Workflow

**Session 1** - Start feature work:
```
/session-summarize
```
Outputs summary, copy to clipboard

**Session 2** - Fresh Claude Code window:
```
Opening prompt:
[paste summary from session 1]

New request: continue from the blocker...
```

## Files

- `commands/session-summarize.md` - Command definition with execution steps
- `scripts/gather-session-summary.sh` - Helper script for gathering data (optional, for automation)
- `.claude-plugin/plugin.json` - Plugin manifest

## Notes

- Output excludes completed work and verbose explanations
- Skips sections with no content
- Total output ~500 words or less
- Git status and diffs load automatically in new session
