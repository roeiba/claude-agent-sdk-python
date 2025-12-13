# Quick Start Guide

## 🚀 Installation (30 seconds)

### Option 1: Automated Install
```bash
cd /path/to/claude-agent-sdk
bash agent_data/install.sh
```

### Option 2: Manual Install
```bash
cd /path/to/claude-agent-sdk
cp -r agent_data/agents agent_data/skills agent_data/settings.json agent_data/CLAUDE.md .claude/
echo -e "\n# Claude Code local settings\n.claude/settings.local.json" >> .gitignore
```

## ✅ Verify Installation
```bash
ls -la .claude/agents/     # Should show 3 agents
ls -la .claude/skills/     # Should show project-conventions
cat .claude/settings.json  # Should show hooks config
```

## 🎯 What You Get

### 3 Specialized Agents
- **code-reviewer** - Reviews code for type safety, async patterns, PEP 8
- **debugger** - Investigates errors and provides surgical fixes
- **test-writer** - Creates comprehensive pytest tests

### 1 Comprehensive Skill
- **project-conventions** - Python 3.10+ coding standards reference

### Auto-formatting Hooks
- Code automatically formatted with ruff after edits
- Type safety reminders before modifications
- Project conventions reminder at session start

## 🧪 Try It Out

Start Claude Code:
```bash
claude
```

Test the agents:
```
> What agents are available?
> Write a simple async function and review it
> Create a test for that function
```

Test the skill:
```
> What are the project conventions for type hints?
> Show me the async patterns I should follow
```

## 📖 Learn More

- **README.md** - Full installation and usage guide
- **VALIDATION_SUMMARY.md** - Quality assurance details
- **DELIVERY_SUMMARY.txt** - Complete feature overview
- **.claude/CLAUDE.md** - Project context (after install)

## 🔧 Customization

Edit `.claude/settings.json` to:
- Add more hooks
- Modify permissions
- Set environment variables

Create `.claude/settings.local.json` for personal overrides (not committed).

## 💡 Tips

1. **Let agents work automatically** - They'll activate when needed
2. **Reference conventions** - Ask about project standards anytime
3. **Use the hooks** - Auto-formatting keeps code consistent
4. **Read agent output** - They provide detailed, actionable feedback

## 🆘 Troubleshooting

**Agents not activating?**
- Check `.claude/agents/` directory exists
- Verify YAML frontmatter is valid

**Hooks not running?**
- Ensure ruff is installed: `pip install ruff`
- Check settings.json syntax

**Need help?**
- See full README.md
- Check VALIDATION_SUMMARY.md

---

**Ready to code!** Start Claude and watch your specialized agents work. 🎉
