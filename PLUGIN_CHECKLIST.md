# Plugin Submission Checklist

Use this checklist before submitting a PR to add your plugin to the marketplace.

## Structure

- [ ] Plugin in `plugins/{name}/` directory
- [ ] Name is kebab-case (lowercase, hyphens, no spaces)
- [ ] `.claude-plugin/plugin.json` exists at plugin root
- [ ] Component directories (`commands/`, `agents/`, `skills/`, etc.) at plugin root, NOT in `.claude-plugin/`
- [ ] README.md exists at plugin root

## Manifest (plugin.json)

- [ ] `name`: Unique, kebab-case, 2-3 words
- [ ] `version`: Semantic versioning (X.Y.Z)
- [ ] `description`: 1 sentence, under 100 chars
- [ ] `author`: Name and email
- [ ] `license`: MIT, Apache-2.0, GPL-3.0, ISC, etc.
- [ ] `keywords`: 2-4 tags for discovery
- [ ] `repository`: GitHub URL (or null)
- [ ] `homepage`: Documentation URL (or null)

## Components

### Commands (if applicable)

- [ ] One `.md` file per command in `commands/` directory
- [ ] YAML frontmatter with `name` and `description`
- [ ] Clear step-by-step instructions for Claude to follow
- [ ] Command name matches file name (without .md)

### Agents (if applicable)

- [ ] One `.md` file per agent in `agents/` directory
- [ ] YAML frontmatter with `description` and `capabilities`
- [ ] Role clearly described
- [ ] 2-3 core capabilities listed

### Skills (if applicable)

- [ ] One subdirectory per skill in `skills/`
- [ ] `SKILL.md` file in each subdirectory (NOT README.md)
- [ ] YAML frontmatter with `name`, `description`, `version`
- [ ] Clear trigger conditions listed
- [ ] Step-by-step execution logic

### Hooks (if applicable)

- [ ] `hooks/hooks.json` exists
- [ ] All paths use `${CLAUDE_PLUGIN_ROOT}`
- [ ] Event handlers properly formatted
- [ ] Scripts referenced actually exist

## Documentation

- [ ] README.md explains what plugin does
- [ ] README.md includes usage examples
- [ ] Dependencies documented (if any)
- [ ] Troubleshooting section (if applicable)
- [ ] Links to Claude Code docs if relevant

## Code Quality

- [ ] No hardcoded paths (use `${CLAUDE_PLUGIN_ROOT}`)
- [ ] No console logging/debug code
- [ ] Error handling present (scripts)
- [ ] Idempotent operations (safe to run multiple times)
- [ ] No security issues (command injection, secrets, etc.)
- [ ] Portable (not OS-specific unless necessary)

## Testing

- [ ] Plugin installed and enabled in Claude Code
- [ ] All commands appear in command palette
- [ ] Commands execute correctly
- [ ] Skills trigger at appropriate times
- [ ] Hooks run without errors
- [ ] No errors in Claude Code console
- [ ] No token-intensive operations that waste resources

## Marketplace Integration

- [ ] Plugin name not in existing marketplace.json
- [ ] Updated `plugins/.claude-plugin/marketplace.json` with entry
- [ ] Entry includes all required fields (name, version, description, path, keywords)
- [ ] Marketplace.json is valid JSON

## PR Submission

- [ ] Branch name: `plugins/your-plugin-name`
- [ ] Commit message clear and descriptive
- [ ] PR description explains what plugin does and why
- [ ] No unrelated changes in PR
- [ ] Existing tests still pass (if applicable)
- [ ] No merge conflicts

## After Merge

- [ ] Monitor issues and feedback
- [ ] Update version for bug fixes and features
- [ ] Keep dependencies current
- [ ] Respond to user questions

---

**Ready to submit?** Open PR against this repository and mention that you've completed this checklist.
