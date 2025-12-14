# Claude Code Configuration for claude-agent-sdk

This directory contains the complete Claude Code configuration for the Claude Agent SDK Python project.

## Contents

### Core Configuration

- **settings.json**: Main configuration file with permissions, hooks, environment variables, and MCP servers
- **CLAUDE.md**: Project context and documentation that Claude reads at session start

### Agents

Custom agents in `agents/` directory:

- **debugger.md**: Python debugging specialist for async SDK code
  - Investigates errors, test failures, type checking issues
  - Provides root cause analysis and minimal fixes
  - Use: `/task debugger "investigate test failure in test_client.py"`

- **test-writer.md**: Expert test writer for pytest with async support
  - Creates comprehensive test suites
  - Handles async patterns correctly
  - Use: `/task test-writer "write tests for new query function"`

- **code-reviewer.md**: Senior code reviewer for type safety and async patterns
  - Reviews for PEP 8, mypy compliance, security
  - Use proactively after code changes
  - Use: `/task code-reviewer "review recent changes"`

### Skills

Skills in `skills/` directory:

- **project-conventions**: Enforces project coding standards
  - Type safety rules (strict mypy)
  - Async patterns (anyio compatibility)
  - PEP 8 compliance
  - SDK-specific best practices
  - Load with: `/skill project-conventions`

### Slash Commands

Custom commands in `commands/` directory:

- **/commit**: Create git commit following project conventions
- **/test**: Run project tests with pytest
- **/lint**: Run linting and formatting checks (ruff + mypy)
- **/build**: Build package wheel with bundled CLI
- **/coverage**: Generate test coverage report

### Rules

Modular rules in `rules/` directory (referenced in settings.json):

- **type-safety.md**: Type hint requirements and mypy rules
- **async-patterns.md**: Async/await best practices
- **testing.md**: Test coverage and pytest requirements

## Installation

To use this configuration, copy the entire `agent_data/` directory contents to `.claude/` in your project:

```bash
# From the project root
cp -r agent_data/* .claude/

# Or create symlinks if you want to track changes
ln -s agent_data/settings.json .claude/settings.json
ln -s agent_data/CLAUDE.md .claude/CLAUDE.md
# etc.
```

## Update .gitignore

Add the recommended entries from `.gitignore-additions` to your project's `.gitignore`:

```bash
cat agent_data/.gitignore-additions >> .gitignore
```

This prevents local settings and cache files from being committed.

## Configuration Highlights

### Hooks

The configuration includes comprehensive hooks:

- **SessionStart**: Welcomes user with project conventions reminder
- **PreToolUse**:
  - Prompts for verification before modifying Python files
  - Logs all bash commands for audit trail
- **PostToolUse**:
  - Auto-runs ruff check and format on Python file changes
  - Reminds about testing and type checking

### Permissions

Allows essential tools:
- File operations: Read, Write, Edit
- Search: Grep, Glob
- Execution: Bash
- Productivity: TodoWrite
- Research: WebSearch, WebFetch

### Environment Variables

Pre-configured environment:
- `PROJECT_NAME=claude-agent-sdk`
- `PYTHON_VERSION=3.10+`
- `PYTHONPATH=src`
- `PYTEST_ASYNCIO_MODE=auto`

### Memory Configuration

Optimized context management:
- `maxContextSize=200000`
- `prioritizeRecent=true`
- `includeSystemPrompts=true`

## Usage Examples

### Using Agents

```bash
# Debug a test failure
/task debugger "The test_query_async test is failing with a coroutine error"

# Write tests for new feature
/task test-writer "Write comprehensive tests for the new hook system"

# Review code changes
/task code-reviewer "Review the changes in client.py for type safety"
```

### Using Skills

```bash
# Load project conventions skill
/skill project-conventions

# Claude will then enforce all coding standards automatically
```

### Using Slash Commands

```bash
# Create a commit
/commit

# Run tests
/test

# Lint code
/lint

# Build package
/build

# Generate coverage
/coverage
```

## Customization

### Local Overrides

Create `.claude/settings.local.json` for user-specific settings that won't be committed:

```json
{
  "env": {
    "MY_API_KEY": "your-key-here"
  }
}
```

### Adding New Agents

1. Create `agents/my-agent.md` with YAML frontmatter
2. Define name, description, tools, and system prompt
3. Use with `/task my-agent "task description"`

### Adding New Skills

1. Create `skills/my-skill/SKILL.md` with frontmatter
2. Define name, description, and instructions
3. Use with `/skill my-skill`

### Adding New Commands

1. Create `commands/my-command.md` with frontmatter
2. Define allowed-tools and description
3. Use with `/my-command`

## Best Practices

1. **Always run quality checks before committing**:
   ```bash
   /lint
   /test
   ```

2. **Use agents proactively**:
   - Run `code-reviewer` after modifying code
   - Run `test-writer` for new features
   - Run `debugger` when encountering errors

3. **Load skills when working on code**:
   ```bash
   /skill project-conventions
   ```

4. **Use descriptive commit messages**:
   ```bash
   /commit
   ```

## Troubleshooting

### Hooks Not Running

Ensure `settings.json` is in `.claude/` directory and properly formatted.

### Agents Not Found

Check that agent files are in `.claude/agents/` with `.md` extension and proper YAML frontmatter.

### Commands Not Working

Verify command files are in `.claude/commands/` and have proper frontmatter with `allowed-tools`.

## Contributing

When improving this configuration:

1. Test changes thoroughly
2. Update this README if adding new features
3. Maintain backward compatibility
4. Document all new hooks, agents, or skills

## Version

Configuration Version: 1.0.0
Compatible with: Claude Code 2.0+
Project: claude-agent-sdk v0.1.16+
