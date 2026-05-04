---
name: hello
description: Simple greeting command demonstrating command structure
---

# Hello Command

Example command showing best practices.

## How It Works

When user types `/hello`, Claude executes these steps:

1. Greet the user
2. Ask their name
3. Respond with personalized greeting

## Implementation

Output to user:

```
Hello! 👋

This is the `/hello` command from example-plugin.

What's your name?
```

Wait for user response. Then continue:

```
Nice to meet you, [Name]! 

This is a simple example of a slash command in Claude Code. Your command worked! 

To create your own commands, see the Contributing Guidelines.
```

## Notes

- Commands are slash-commands shown in Claude Code's command palette
- File format: Markdown with YAML frontmatter
- Instructions are for Claude to follow, not code to execute
- Keep instructions clear and step-by-step
