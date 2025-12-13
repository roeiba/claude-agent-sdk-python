# Claude Code Configuration for Claude Agent SDK

This directory contains a complete, production-ready Claude Code configuration for the Claude Agent SDK Python project.

## 📦 What's Included

### Core Configuration
- **settings.json** - Project settings with hooks, permissions, and environment variables
- **CLAUDE.md** - Comprehensive project context and documentation
- **GITIGNORE_ADDITION.txt** - Recommended .gitignore entry for local settings

### Specialized Agents (3)
Located in `agents/`:

1. **code-reviewer.md** - Expert Python code reviewer
   - Checks type safety, async patterns, PEP 8 compliance
   - Reviews for SDK-specific patterns
   - Provides critical/warning/suggestion feedback
   - Use after writing or modifying code

2. **debugger.md** - Python debugging specialist
   - Investigates errors, test failures, type issues
   - Root cause analysis expert
   - Provides minimal, surgical fixes
   - Use when encountering any errors

3. **test-writer.md** - Comprehensive test author
   - Creates pytest tests with async support
   - Follows pytest-asyncio patterns
   - Provides excellent test coverage
   - Use when writing new features

### Skills (1)
Located in `skills/`:

1. **project-conventions** - Claude Agent SDK coding standards
   - Type hints requirements
   - Async patterns
   - PEP 8 compliance
   - SDK-specific conventions
   - Quick reference for all developers

## 🚀 Installation

Copy the contents of this `agent_data` folder to your project's `.claude` directory:

```bash
# From the project root
cp -r agent_data/agents .claude/
cp -r agent_data/skills .claude/
cp agent_data/settings.json .claude/
cp agent_data/CLAUDE.md .claude/

# Add the recommended .gitignore entry
cat agent_data/GITIGNORE_ADDITION.txt >> .gitignore
```

Or if you prefer to merge settings:
```bash
# Manually merge agent_data/settings.json with your existing .claude/settings.json
```

## ⚙️ Configuration Highlights

### Hooks Configured

**SessionStart**
- Reminds Claude about project conventions
- Emphasizes type hints, async patterns, pytest-asyncio

**PreToolUse** (Write|Edit)
- Prompts Claude to verify type hints and PEP 8 compliance before changes

**PostToolUse** (Write|Edit)
- Auto-runs `ruff check --fix` on modified files
- Auto-runs `ruff format` on modified files
- Ensures code style consistency

### Permissions
Default permissions allow:
- Read, Write, Edit (file operations)
- Grep, Glob (code search)
- Bash (running tests, linters, type checks)

### Environment Variables
- `PROJECT_NAME`: claude-agent-sdk
- `PYTHON_VERSION`: 3.10+
- `RUFF_OUTPUT_FORMAT`: concise

## 🤖 How to Use the Agents

### Automatic Invocation
Claude will automatically invoke agents based on context:
- Writing code → code-reviewer runs automatically
- Encountering errors → debugger activates
- Need tests → test-writer engages

### Manual Invocation
You can also manually request agents:
```
"Please use the code-reviewer agent to review my latest changes"
"Have the debugger investigate this test failure"
"Use the test-writer to create comprehensive tests"
```

## 📚 Using the Skills

The `project-conventions` skill is automatically available. Reference it when:
- Writing new code
- Reviewing code
- Setting up development environment
- Onboarding new contributors

Claude will use it automatically when writing or reviewing code to ensure compliance with project standards.

## 🔍 Settings Details

### Safe Hooks
The PostToolUse hooks use safe patterns:
- Commands redirect errors to `/dev/null` with `|| true`
- Won't fail if ruff isn't installed
- Won't block normal workflow
- Only format the specific file that was modified (`$FILE_PATH`)

### Type Safety Focus
All configurations emphasize:
- Strict mypy compliance
- Complete type hints
- No implicit Optional
- Proper async patterns

### Testing Support
Configurations support:
- pytest with pytest-asyncio
- Async test patterns
- Comprehensive coverage
- Test-driven development

## 🛡️ Security Features

- No hardcoded secrets in any configuration
- Validation prompts before file modifications
- Safe command patterns in hooks
- Environment variable usage for sensitive data

## 📖 Documentation

### CLAUDE.md Contents
- Project overview and tech stack
- Directory structure
- Development commands
- Coding conventions (detailed)
- Key components explanation
- Common patterns and best practices
- Security guidelines
- Testing strategy

### Agent Documentation
Each agent has:
- Clear description for when to invoke
- Comprehensive system prompt
- Specific checklists and processes
- Code examples
- Output format specifications
- Best practices

### Skill Documentation
The project-conventions skill includes:
- Quick reference guide
- Code examples (correct vs incorrect)
- Type hints requirements
- Async patterns
- Common mistakes to avoid
- Pre-commit checklist

## 🔧 Customization

### Adding More Agents
Create new `.md` files in `agents/` with YAML frontmatter:
```markdown
---
name: your-agent-name
description: When to use this agent
tools: Read, Write, Grep
model: sonnet
---

Your agent's system prompt here...
```

### Adding More Skills
Create new directories in `skills/` with a `SKILL.md` file:
```
skills/
└── your-skill-name/
    └── SKILL.md
```

### Customizing Hooks
Edit `settings.json` to add or modify hooks:
- SessionStart: Runs at session start
- PreToolUse: Runs before tool execution
- PostToolUse: Runs after tool execution
- Stop: Runs at session end

### Local Overrides
Create `.claude/settings.local.json` for personal settings that won't be committed:
```json
{
  "hooks": {
    "SessionStart": [
      {
        "type": "prompt",
        "prompt": "My personal reminder..."
      }
    ]
  }
}
```

## ✅ Quality Checklist

This configuration provides:
- ✅ 3 specialized agents (code-reviewer, debugger, test-writer)
- ✅ 1 comprehensive skill (project-conventions)
- ✅ Complete settings.json with hooks
- ✅ Detailed CLAUDE.md project context
- ✅ .gitignore recommendation
- ✅ Safe, non-dangerous hook patterns
- ✅ Production-ready configuration
- ✅ Security best practices
- ✅ Comprehensive documentation

## 🚦 Verification

After installation, verify the setup:

```bash
# Check files are in place
ls -la .claude/agents/
ls -la .claude/skills/
cat .claude/settings.json
cat .claude/CLAUDE.md

# Start Claude Code and verify
claude
# Try: "What agents are available?"
# Try: "Show me the project conventions"
```

## 📝 Next Steps

1. Copy files to `.claude/` directory
2. Add .gitignore entry
3. Review settings.json and customize if needed
4. Test agent invocation with a simple code change
5. Verify hooks are working (write a file, check formatting)
6. Share with your team!

## 🤝 Contributing

When contributing to this configuration:
- Keep agent descriptions clear and specific
- Follow the official Claude Code documentation formats
- Test all hooks before committing
- Update this README with changes
- Maintain security best practices

## 📄 License

This configuration follows the same license as the Claude Agent SDK project.

---

**Generated for**: claude-agent-sdk (Python 3.10+)
**Configuration Version**: 1.0
**Last Updated**: 2025-12-13
