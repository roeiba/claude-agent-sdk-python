---
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git diff:*)
description: Create a git commit following project conventions
---

## Context

- Current git status: !`git status`
- Current git diff (staged and unstaged changes): !`git diff HEAD`
- Current branch: !`git branch --show-current`
- Recent commits for style reference: !`git log --oneline -10`

## Your task

Based on the above changes, create a single git commit following these guidelines:

### Commit Message Format

1. **Subject line** (max 72 chars):
   - Use present tense ("Add feature" not "Added feature")
   - Start with a verb (Add, Update, Fix, Remove, Refactor, etc.)
   - Be specific and descriptive

2. **Body** (optional, after blank line):
   - Explain what and why, not how
   - Wrap at 72 characters

3. **Footer**:
   ```
   🤖 Generated with [Claude Code](https://claude.com/claude-code)

   Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
   ```

### Examples

```
Add async query function with type hints

Implements the query() function that returns AsyncIterator[Message].
Uses strict type hints and follows async patterns.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

```
Fix missing await in client message handler

The message handler was returning a coroutine instead of awaiting it,
causing "coroutine never awaited" runtime errors.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

### Instructions

1. Stage all relevant changes with `git add`
2. Create commit with proper message format using HEREDOC:
   ```bash
   git commit -m "$(cat <<'EOF'
   Your commit message here.

   🤖 Generated with [Claude Code](https://claude.com/claude-code)

   Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
   EOF
   )"
   ```
3. Run `git status` to verify

You have the capability to call multiple tools in a single response. Stage and create the commit in a single message.
