# Claude Code Plugin Marketplace

Community-driven plugin collection for Claude Code. Extend Claude Code with commands, agents, skills, and hooks.

## Installation

1. Clone this repository:
```bash
git clone https://github.com/user/claude-code-plugins.git
cd claude-code-plugins
```

2. Open Claude Code settings (File → Preferences → Settings)

3. Add marketplace path to `pluginDirectories`:
```json
{
  "pluginDirectories": [
    "~/.claude/plugins",
    "/path/to/claude-code-plugins/plugins"
  ]
}
```

4. Restart Claude Code. Plugins auto-discover and enable.

## Available Plugins

### Session Summarize
Extract current session context (todos, plan, decisions, blockers) for pasting into fresh sessions.

- **Type**: Command + Script
- **Activation**: `/session-summarize`
- **Use case**: Resume work across session boundaries
- **Files changed**: Captures git status, recent commits
- **Version**: 0.1.0

[View Plugin](./plugins/session-summarize) | [README](./plugins/session-summarize/README.md)

### Memory Manage
Structured persistent memory system at `.claude/memory/` with auto-save and consolidation skills.

- **Type**: Skills + Command
- **Activation**: Auto-trigger on learn/decide, manual `/memory-reorganize`
- **Use case**: Cross-session knowledge retention, decision history
- **Categories**: general, domain/{topic}, tools/{tool}
- **Version**: 0.1.0

[View Plugin](./plugins/memory-manage) | [README](./plugins/memory-manage/README.md)

## Plugin Development

See [CONTRIBUTING.md](./CONTRIBUTING.md) for:
- Plugin structure guidelines
- How to add to marketplace
- Testing and validation
- Submission process

## Quick Start: Create Plugin

```bash
mkdir plugins/my-plugin
cd plugins/my-plugin

# Create manifest
mkdir .claude-plugin
cat > .claude-plugin/plugin.json << 'EOF'
{
  "name": "my-plugin",
  "version": "0.1.0",
  "description": "What this plugin does",
  "author": { "name": "Your Name" },
  "license": "MIT",
  "keywords": ["tag1", "tag2"]
}
EOF

# Add components (commands, agents, skills, hooks)
mkdir commands
# ... add .md files to commands/

# Create README
cat > README.md << 'EOF'
# My Plugin

Description and usage.
EOF
```

See [Plugin Structure Guide](./CONTRIBUTING.md#plugin-structure) for details.

## Organization

```
plugins/
├── session-summarize/         # Plugin name in kebab-case
│   ├── .claude-plugin/
│   │   └── plugin.json       # Required manifest
│   ├── commands/              # Slash commands
│   ├── agents/                # Subagents
│   ├── skills/                # Auto-triggering skills
│   ├── hooks/                 # Event handlers
│   └── README.md
├── memory-manage/
│   └── ...
└── your-plugin/
    └── ...
```

## Marketplace Catalog

See [plugins/.claude-plugin/marketplace.json](./plugins/.claude-plugin/marketplace.json) for full registry of plugins and versions.

## Contributing

1. Develop plugin in `plugins/{name}/`
2. Ensure structure matches [guidelines](./CONTRIBUTING.md)
3. Test locally with Claude Code
4. Submit PR with updated marketplace.json
5. Maintainers review and merge

See [CONTRIBUTING.md](./CONTRIBUTING.md) for full process.

## License

All plugins in this marketplace are licensed under their respective licenses. Default is MIT.

## Support

- **Claude Code Docs**: https://claude.ai/code
- **Plugin Issues**: Open issue in this repo
- **Ideas**: Discussions or PRs welcome

## Roadmap

- [ ] Plugin validation script
- [ ] Auto-testing on PR
- [ ] Plugin stats/ratings
- [ ] Discovery page
- [ ] Versioning & dependency management
- [ ] Plugin registry API
