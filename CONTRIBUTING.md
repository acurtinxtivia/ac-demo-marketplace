# Contributing Plugins

Add plugins to the Claude Code Plugin Marketplace. This guide covers structure, guidelines, and submission.

## Plugin Structure

Every plugin follows standard directory layout with auto-discovery:

```
your-plugin/
├── .claude-plugin/
│   └── plugin.json          # Required: manifest
├── commands/                 # Optional: slash commands
│   └── command-name.md
├── agents/                   # Optional: subagents
│   └── agent-name.md
├── skills/                   # Optional: auto-triggering skills
│   └── skill-name/
│       └── SKILL.md
├── hooks/                    # Optional: event handlers
│   ├── hooks.json
│   └── scripts/
├── .mcp.json                # Optional: MCP servers
└── README.md                # Required: documentation
```

**Critical**: Component directories MUST be at plugin root, NOT inside `.claude-plugin/`.

### Plugin Manifest (plugin.json)

Required fields:
```json
{
  "name": "your-plugin",
  "version": "1.0.0",
  "description": "What this plugin does",
  "author": {
    "name": "Your Name",
    "email": "your@email.com"
  },
  "license": "MIT",
  "keywords": ["category", "feature"]
}
```

**Rules**:
- `name`: kebab-case, unique, 2-3 words
- `version`: semantic versioning (MAJOR.MINOR.PATCH)
- `description`: 1 sentence
- `license`: MIT, Apache-2.0, GPL-3.0, ISC, etc.
- `keywords`: 2-4 tags for discovery

**Optional** (recommended):
```json
{
  "repository": "https://github.com/user/repo",
  "homepage": "https://docs.example.com",
  "bugs": "https://github.com/user/repo/issues"
}
```

## Component Types

### Commands

Slash commands shown as `/command-name` in Claude Code.

**Location**: `commands/command-name.md`

**Format**:
```markdown
---
name: command-name
description: What this command does
---

# Command Title

Instructions for Claude to follow...
```

- One `.md` file per command
- YAML frontmatter with name + description
- Clear step-by-step instructions
- No code blocks in description (that's in body)

### Agents

Specialized subagents for specific tasks.

**Location**: `agents/agent-name.md`

**Format**:
```markdown
---
description: Agent role and expertise
capabilities:
  - Capability 1
  - Capability 2
---

Detailed instructions and knowledge...
```

- One `.md` file per agent
- Describe role clearly
- List 2-3 core capabilities
- Include domain knowledge in body

### Skills

Auto-triggering skills for context-sensitive automation.

**Location**: `skills/skill-name/SKILL.md`

**Format**:
```markdown
---
name: Skill Name
description: When to trigger this skill
version: 1.0.0
---

Detailed instructions...
```

- One subdirectory per skill
- Must have `SKILL.md` (not README.md)
- Description = trigger conditions
- Can include supporting files (scripts, examples, references)

### Hooks

Event handlers responding to Claude Code lifecycle events.

**Location**: `hooks/hooks.json`

**Format**:
```json
{
  "SessionStart": [{
    "matcher": "*",
    "hooks": [{
      "type": "command",
      "command": "bash ${CLAUDE_PLUGIN_ROOT}/scripts/init.sh"
    }]
  }]
}
```

Use `${CLAUDE_PLUGIN_ROOT}` for all paths.

## Guidelines

### Naming

- **Plugin**: kebab-case, 2-3 words (`code-review-assistant`, `test-runner`)
- **Components**: kebab-case (`run-tests.md`, `api-client/`)
- **Files**: kebab-case with appropriate extensions (`.md`, `.sh`, `.py`)

### Documentation

- **README.md**: Required. Explain what plugin does, how to use, examples.
- **Inline comments**: Keep minimal. Code should be self-documenting.
- **Examples**: Show realistic workflows when helpful.
- **Dependencies**: List any required tools/versions.

### Code Quality

- Portable: Test on macOS, Linux, Windows where possible
- Secure: No command injection, hardcoded secrets, or destructive operations
- Robust: Handle errors gracefully
- Idempotent: Commands safe to run multiple times
- Documented: Inline explanations for non-obvious logic

### Size & Scope

- **Command**: 1-2 clear responsibilities
- **Agent**: Focused domain expertise, 3-5 capabilities
- **Skill**: Single trigger condition, clear activation rules
- **Hook**: Event-driven, minimal overhead

Avoid kitchen-sink plugins. Split large features into separate plugins if they serve different audiences.

### Paths

Use `${CLAUDE_PLUGIN_ROOT}` for all intra-plugin references:

```bash
# In hooks.json
"command": "bash ${CLAUDE_PLUGIN_ROOT}/scripts/run.sh"

# In executed scripts
source "${CLAUDE_PLUGIN_ROOT}/lib/common.sh"

# Never use
"/Users/name/plugins/my-plugin"    # Hardcoded paths
"./scripts/tool.sh"                 # Relative to CWD
```

## Submission Process

### Before Submitting

1. **Test locally**
   ```bash
   git clone https://github.com/anthropics/claude-code-plugins.git
   cd claude-code-plugins
   # Add pluginDirectories path to Claude Code settings
   # Test your plugin in Claude Code
   ```

2. **Validate structure**
   - [ ] `name` is unique (check marketplace.json)
   - [ ] `.claude-plugin/plugin.json` exists
   - [ ] Component directories at plugin root (not in `.claude-plugin/`)
   - [ ] All paths use `${CLAUDE_PLUGIN_ROOT}`
   - [ ] README.md explains what plugin does
   - [ ] All dependencies documented

3. **Test functionality**
   - [ ] Commands show up in slash menu
   - [ ] Commands execute as documented
   - [ ] Skills trigger at appropriate times
   - [ ] Hooks run without errors
   - [ ] No console errors or warnings

### Submit PR

1. Fork the marketplace repo
2. Create branch: `git checkout -b plugins/your-plugin`
3. Add plugin to `plugins/your-plugin/`
4. Update `plugins/.claude-plugin/marketplace.json` with entry:
   ```json
   {
     "name": "your-plugin",
     "version": "1.0.0",
     "description": "What it does",
     "path": "./plugins/your-plugin",
     "keywords": ["tag1", "tag2"]
   }
   ```
5. Commit with clear message:
   ```
   feat: add your-plugin

   Adds {feature description}.
   
   - Command/skill/agent description
   - Key functionality
   ```
6. Push and open PR
7. Maintainers review and merge

## Maintenance

After merge:

- Monitor issues/feedback
- Update version in `plugin.json` for bug fixes or features
- Keep dependencies current
- Document breaking changes in commit messages
- Consider deprecating old versions (note in README)

## Helpful Resources

- [Plugin Structure Guide](./CONTRIBUTING.md#plugin-structure)
- [Examples](./plugins/) in this repo
- [Claude Code Docs](https://claude.ai/code)
- [Markdown Reference](https://commonmark.org/)

## Questions?

Open an issue or discussion in this repo. Community feedback helps improve marketplace standards.

---

**Thank you for contributing!** Every plugin makes Claude Code more powerful.
