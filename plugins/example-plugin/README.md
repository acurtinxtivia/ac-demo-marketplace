# Example Plugin

Template plugin demonstrating Claude Code plugin structure and best practices.

This plugin is for reference—start here when creating a new plugin.

## What This Plugin Shows

- Standard directory structure
- Proper `plugin.json` manifest
- Command definition
- Skill definition
- Documentation

## Components

### Command: `/hello`

Simple slash command that outputs a greeting.

**File**: `commands/hello.md`

Demonstrates:
- YAML frontmatter
- Clear instructions for Claude to follow
- How commands get invoked

### Skill: Example Skill

Auto-triggering skill that fires when relevant.

**File**: `skills/example/SKILL.md`

Demonstrates:
- Trigger conditions
- Auto-activation logic
- Skill vs command difference

## How to Use This Template

1. Copy `example-plugin/` directory
2. Rename to your plugin name (kebab-case): `cp -r example-plugin/ my-new-plugin/`
3. Update `plugin.json`:
   - Change `name` to your plugin name
   - Update `description`
   - Set your name/email in `author`
   - Add relevant `keywords`
4. Create your components (commands, skills, agents, hooks)
5. Update this README with actual documentation
6. Test in Claude Code
7. Submit PR to marketplace

## File Checklist

When creating a plugin, ensure you have:

- [ ] `.claude-plugin/plugin.json` — manifest with all required fields
- [ ] `README.md` — explains what plugin does
- [ ] `commands/` — if adding commands (one `.md` file per command)
- [ ] `agents/` — if adding agents (one `.md` file per agent)
- [ ] `skills/` — if adding skills (one subdirectory per skill with `SKILL.md`)
- [ ] `hooks/` — if adding hooks (hooks.json + scripts)

## Key Rules

1. **Component directories at root**: `commands/`, `agents/`, `skills/` must be at plugin root, NOT inside `.claude-plugin/`
2. **Use ${CLAUDE_PLUGIN_ROOT}**: All intra-plugin paths must use this variable
3. **Kebab-case naming**: Plugin and component names in kebab-case
4. **Semantic versioning**: Version in `plugin.json` as MAJOR.MINOR.PATCH
5. **Single responsibility**: Each command/skill should do one thing well

## See Also

- Full [Contributing Guidelines](../../CONTRIBUTING.md)
- [Session Summarize Plugin](../session-summarize/) — real example with commands
- [Memory Manage Plugin](../memory-manage/) — real example with skills
